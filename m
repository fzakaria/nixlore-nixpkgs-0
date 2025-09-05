From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-cts: 1.4.3.2 -> 1.4.3.3
Date: Fri, 05 Sep 2025 12:00:24 +0000
Message-ID: <439936.c3258099264@nixpkgs.nixlore.dev>
In-Reply-To: <439936@nixpkgs.nixlore.dev>
References: <439936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439936#issuecomment-3258099264
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test failed before as well and it runs fine outside of the test sandbox.
Not sure how to fix it unfortunately, `patchelf --add-rpath "${vulkan-loader}/lib" --add-needed "libvulkan.so" $out/bin/deqp-vk` only resulted in
```
bin/deqp-vk: bin/deqp-vk: no version information available (required by bin/deqp-vk)
```

@NixOS/nixpkgs-merge-bot merge
