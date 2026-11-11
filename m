From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pycketcasts: 1.0.1 -> 0-unstable-2022-07-12, switch upstream to codeberg
Date: Wed, 11 Nov 2026 23:11:26 +0000
Message-ID: <580361.rc4544252404@nixpkgs.nixlore.dev>
In-Reply-To: <580361.patch.bdbe7da5db43@nixpkgs.nixlore.dev>
References: <580361@nixpkgs.nixlore.dev> <580361.patch.bdbe7da5db43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580361#discussion_r4544252404
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycketcasts/default.nix b/pkgs/development/python-modules/pycketcasts/default.nix
> @@ -30,8 +33,8 @@ buildPythonPackage rec {
> [...]
>      description = "Module to interact with PocketCast's unofficial API";
> -    homepage = "https://github.com/nwithan8/pycketcasts";
> +    homepage = "https://codeberg.org/nwithan8/pycketcasts";
>      license = lib.licenses.gpl3Only;
>      maintainers = with lib.maintainers; [ fab ];
>    };
> -}
> +})

```suggestion
}
```
