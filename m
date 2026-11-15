From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.datalab-platform: 1.2.2 -> 1.4.1
Date: Sun, 15 Nov 2026 19:14:14 +0000
Message-ID: <586824.rc4579806309@nixpkgs.nixlore.dev>
In-Reply-To: <586824.patch.cddb729d79df@nixpkgs.nixlore.dev>
References: <586824@nixpkgs.nixlore.dev> <586824.patch.cddb729d79df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586824#discussion_r4579806309
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sigima/default.nix b/pkgs/development/python-modules/sigima/default.nix
> @@ -108,19 +109,17 @@ buildPythonPackage (finalAttrs: {
> [...]
> -    ];
>    };
>  
> -  nativeCheckInputs = [
> -    pytestCheckHook
> +  disabledTests = [
> +    # TODO re-enable this test when imagecodecs with cctitt support
> +    # added in https://github.com/NixOS/nixpkgs/pull/582105 is available for nixpkgs master

Thanks, that's the right approach.
