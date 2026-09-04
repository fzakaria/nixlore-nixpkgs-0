From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.xformers: fix torch 2.13.0 compatibility
Date: Fri, 04 Sep 2026 09:07:59 +0000
Message-ID: <559802.rc3932521069@nixpkgs.nixlore.dev>
In-Reply-To: <559802.patch.d4017814e55e@nixpkgs.nixlore.dev>
References: <559802@nixpkgs.nixlore.dev> <559802.patch.d4017814e55e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559802#discussion_r3932521069
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xformers/default.nix b/pkgs/development/python-modules/xformers/default.nix
> @@ -147,6 +148,11 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
>      # Those tests require access to the GPU and should be tagged accordingly:
>      # https://github.com/facebookresearch/xformers/pull/1385
>      "tests/test_fwbw_overlap.py"
> +

https://github.com/facebookresearch/xformers/commit/f06b9a7b0db97a78913ca8dc1652468a0527dc80 fixes the crash
