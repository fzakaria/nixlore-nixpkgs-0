From: "tuxy" <tuxy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xenia-canary: 0-unstable-2025-07-07 -> 0-unstable-2025-07-21
Date: Mon, 21 Jul 2025 12:26:16 +0000
Message-ID: <427125.c3096533558@nixpkgs.nixlore.dev>
In-Reply-To: <427125@nixpkgs.nixlore.dev>
References: <427125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427125#issuecomment-3096533558
X-GitHub-Login: tuxy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 427125`

Logs: https://github.com/tuxy/nixpkgs-review-gha/actions/runs/16416726403

---
### `x86_64-linux`

  :x: 1 package failed to build:

- xenia-canary

---

Error logs: `x86_64-linux`

xenia-canary
<pre>Generated build/xenia-gpu-vulkan.cmake...
Generated build/xenia-hid.cmake...
Generated build/xenia-hid-nop.cmake...
Generated build/xenia-hid-skylander.cmake...
Generated build/xenia-kernel.cmake...
Generated build/xenia-patcher.cmake...
Generated build/xenia-ui.cmake...
Generated build/xenia-ui-vulkan.cmake...
Generated build/xenia-vfs.cmake...
Generated build/xenia-apu-sdl.cmake...
Generated build/xenia-helper-sdl.cmake...
Generated build/xenia-hid-sdl.cmake...
Done (3893ms).

Success!
WARNING: Git should be installed and on PATH. Version info will be omitted from all binaries!

usage: xenia-build [-h]
                   {setup,pull,premake,build,buildshaders,devenv,gentests,test,gputest,clean,nuke,lint,format,style,tidy,stub} ...
xenia-build: error: unrecognized arguments: -j 4</pre>
