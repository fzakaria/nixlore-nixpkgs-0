From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {catala,catala-lsp,catala-format}: Init at 1.0.0
Date: Thu, 13 Nov 2025 16:05:44 +0000
Message-ID: <451934.rc2524051328@nixpkgs.nixlore.dev>
In-Reply-To: <451934.patch.eb9af1c1c674@nixpkgs.nixlore.dev>
References: <451934@nixpkgs.nixlore.dev> <451934.patch.eb9af1c1c674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451934#discussion_r2524051328
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/catala/package.nix b/pkgs/by-name/ca/catala/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +    visitors
> +    unionFind
> +    ninja
> +  ]
> +  ++ lib.optionals pythonSupport [
> +    (python3.withPackages(ps: with ps; [
> +      gmpy2
> +      dateutil

```suggestion
      python-dateutil
```
