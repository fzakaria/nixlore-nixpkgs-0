From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.datalab-platform: 1.2.2 -> 1.4.1
Date: Fri, 13 Nov 2026 15:50:38 +0000
Message-ID: <586824.rc4565498160@nixpkgs.nixlore.dev>
In-Reply-To: <586824.rc4552456530@nixpkgs.nixlore.dev>
References: <586824@nixpkgs.nixlore.dev> <586824.rc4552456530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586824#discussion_r4565498160
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sigima/default.nix b/pkgs/development/python-modules/sigima/default.nix
> @@ -108,19 +109,18 @@ buildPythonPackage (finalAttrs: {
> [...]
> -    ];
>    };
>  
>    nativeCheckInputs = [
>      pytestCheckHook
> +    jsonschema
> +    pytest
> +    pytest-xvfb

removed
