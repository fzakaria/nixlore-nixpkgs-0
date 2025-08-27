From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.telethon: 1.37.0 -> 1.40.0
Date: Wed, 27 Aug 2025 00:34:00 +0000
Message-ID: <436737.rc2302480567@nixpkgs.nixlore.dev>
In-Reply-To: <436737.patch.c70b58962e8c@nixpkgs.nixlore.dev>
References: <436737@nixpkgs.nixlore.dev> <436737.patch.c70b58962e8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436737#discussion_r2302480567
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/telethon/default.nix b/pkgs/development/python-modules/telethon/default.nix
> @@ -49,16 +66,11 @@ buildPythonPackage rec {
> [...]
> -    "test_private_get_extension"
> -  ];
> -
>    meta = {
>      homepage = "https://github.com/LonamiWebs/Telethon";
>      description = "Full-featured Telegram client library for Python 3";
>      license = lib.licenses.mit;
> +    changelog = "https://github.com/LonamiWebs/Telethon/blob/${version}/readthedocs/misc/changelog.rst";

404
```suggestion
    changelog = "https://github.com/LonamiWebs/Telethon/blob/${src.tag}/readthedocs/misc/changelog.rst";
```
