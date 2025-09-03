From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.duden: 0.19.1 -> 0.19.2
Date: Wed, 03 Sep 2025 19:06:36 +0000
Message-ID: <439927.rc2319931527@nixpkgs.nixlore.dev>
In-Reply-To: <439927.patch.d205a6e3d7f1@nixpkgs.nixlore.dev>
References: <439927@nixpkgs.nixlore.dev> <439927.patch.d205a6e3d7f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439927#discussion_r2319931527
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/duden/default.nix b/pkgs/development/python-modules/duden/default.nix
> @@ -14,14 +14,14 @@
> [...]
> -    version = "0.19.1";
> +    version = "0.19.2";
>      pyproject = true;
>  
>      src = fetchFromGitHub {
>        owner = "radomirbosak";
>        repo = "duden";
>        rev = finalAttrs.version;

```suggestion
      tag = finalAttrs.version;
```
and use `src.tag` in `meta.changelog`
