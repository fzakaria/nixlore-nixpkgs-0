From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: fix darwin build, add missing platform wheels
Date: Mon, 16 Mar 2026 18:25:33 +0000
Message-ID: <499992.rc2942157687@nixpkgs.nixlore.dev>
In-Reply-To: <499992.patch.bf8fce55ec27@nixpkgs.nixlore.dev>
References: <499992@nixpkgs.nixlore.dev> <499992.patch.bf8fce55ec27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499992#discussion_r2942157687
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anki-mac-helper/default.nix b/pkgs/development/python-modules/anki-mac-helper/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    owner = "ankitects";
> +    repo = "anki";
> +    rev = "25.09.2";
> +    hash = "sha256-0hLTQR7f7s58DUgAZbDeREMee6VrqAKHyhS1Hs/Em1A=";
> +    fetchSubmodules = true;
> +  };
> +
> +  sourceRoot = "source/qt/mac";

```suggestion
  sourceRoot = "${finalAttrs.src.name}/qt/mac";
```
