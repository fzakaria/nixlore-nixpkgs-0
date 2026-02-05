From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.bitsandbytes
Date: Thu, 05 Feb 2026 15:49:55 +0000
Message-ID: <486415.c3854518224@nixpkgs.nixlore.dev>
In-Reply-To: <486415@nixpkgs.nixlore.dev>
References: <486415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486415#issuecomment-3854518224
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really do much with CUDA but it looks like an incompatibility with CUDA and newer glibc releases. We're using CUDA `12.8` and GCC 14 but I've seen the same error with CUDA `13` so even an update probably wouldn't help yet.

https://forums.developer.nvidia.com/t/fedora-43-and-nvcc-cuda13-1-error-exception-specification-is-incompatible-rsqrt-rsqrtf/354510
