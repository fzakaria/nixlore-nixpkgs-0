From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gstools: 1.6.1 -> 1.7.0
Date: Tue, 22 Jul 2025 22:23:54 +0000
Message-ID: <426988.rc2223938833@nixpkgs.nixlore.dev>
In-Reply-To: <426988.patch.aa565ae949b8@nixpkgs.nixlore.dev>
References: <426988@nixpkgs.nixlore.dev> <426988.patch.aa565ae949b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426988#discussion_r2223938833
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gstools/default.nix b/pkgs/development/python-modules/gstools/default.nix
> @@ -5,58 +5,71 @@
> [...]
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "GeoStat-Framework";
>      repo = "GSTools";
>      tag = "v${version}";
> -    hash = "sha256-Aieuk0Xjlut8rTZoFHcBpPtyIj/fstMrHiiKyDOpQlg=";
> +    hash = "sha256-5Aaa5Um9yTIAFURW7xd9x1ukhheD7zr1Gj5MQWd/idU=";

```
error: hash mismatch in fixed-output derivation '/nix/store/wsvcv1aafhh6d5xqvvhjgsc1il37apc3-source.drv':
         specified: sha256-5Aaa5Um9yTIAFURW7xd9x1ukhheD7zr1Gj5MQWd/idU=
            got:    sha256-rQ7mSa1BWAaRiiE6aQD6jl8BktihY9bjFJV+5eT9n/M=
```
