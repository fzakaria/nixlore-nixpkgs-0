From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cef-binary: 142.0.10 -> 147.0.10
Date: Sun, 26 Apr 2026 18:25:39 +0000
Message-ID: <513755.c4322696614@nixpkgs.nixlore.dev>
In-Reply-To: <513755@nixpkgs.nixlore.dev>
References: <513755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513755#issuecomment-4322696614
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I cannot get what graphite calls "accelerated UI rendering" to work:

```
ERR: Display.cpp:1097 (initialize): ANGLE Display::initialize error 0: Internal Vulkan error (-9): The requested version of Vulkan is not supported by the driver or is otherwise incompatible for implementation-specific reasons, in ../../third_party/angle/src/libANGLE/renderer/vulkan/vk_renderer.cpp, initialize:2601.
[309991:310005:0426/201919.936327:FATAL:content/browser/gpu/gpu_data_manager_impl_private.cc:417] GPU process isn't usable. Goodbye.
Trace/breakpoint trap      (core dumped) result/bin/graphite
```

Hardware acceleration works fine for stremio-linux-shell though, so that might not be a me problem.

@timon-schelling I noticed you're updating CEF upstream in https://github.com/GraphiteEditor/Graphite/pull/4048. Do you have any insights on that, by any chance? Can you reproduce the UI acceleration issue?
