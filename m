From: "dzmitry-lahoda" <dzmitry-lahoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: fix on darwin aarch64
Date: Mon, 27 Apr 2026 18:17:40 +0000
Message-ID: <513735.rc3149344887@nixpkgs.nixlore.dev>
In-Reply-To: <513735.rc3143964213@nixpkgs.nixlore.dev>
References: <513735@nixpkgs.nixlore.dev> <513735.rc3143964213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513735#discussion_r3149344887
X-GitHub-Login: dzmitry-lahoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xformers/default.nix b/pkgs/development/python-modules/xformers/default.nix
> @@ -55,6 +55,12 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
>    postPatch = ''
>      touch xformers/components/__init__.py
>      touch xformers/components/attention/__init__.py
> +
> +    # https://github.com/facebookresearch/xformers/issues/1394

as alternative i can ignore tests for now or ignore specific test via filter if python have
