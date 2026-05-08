From: "HiroseKoichi" <HiroseKoichi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llama-cpp-vulkan
Date: Fri, 08 May 2026 22:02:59 +0000
Message-ID: <515815.c4410170557@nixpkgs.nixlore.dev>
In-Reply-To: <515815@nixpkgs.nixlore.dev>
References: <515815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515815#issuecomment-4410170557
X-GitHub-Login: HiroseKoichi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not familiar with the packaging side of Nixos, or in general, so I don't know if there's something specific I need to do to properly test it, but I made the change locally by adding an overlay before I submitted the issue, which does allow it to build and the package works as intended.

As a side note, shouldn't `spirv-headers` be in `vulkanBuildInputs` as opposed to `nativeBuildInputs` since it's only used when building for Vulkan?
