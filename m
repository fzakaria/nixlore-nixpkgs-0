From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] audible-cli: 0.3.3 -> 0.4.0
Date: Thu, 23 Jul 2026 12:12:30 +0000
Message-ID: <544826.rc3637970348@nixpkgs.nixlore.dev>
In-Reply-To: <544826.patch.9d0df86e63e5@nixpkgs.nixlore.dev>
References: <544826@nixpkgs.nixlore.dev> <544826.patch.9d0df86e63e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544826#discussion_r3637970348
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/audible/default.nix b/pkgs/development/python-modules/audible/default.nix
> @@ -41,7 +48,24 @@ buildPythonPackage rec {
> [...]
> +      orjson
> +      ujson
> +    ];
> +  };
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    git

Please use gitMinimal here
