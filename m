From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reef: 0.2.0 -> 0.3.0
Date: Tue, 24 Feb 2026 11:59:03 +0000
Message-ID: <493460.rc2846558788@nixpkgs.nixlore.dev>
In-Reply-To: <493460.patch.2559b76be186@nixpkgs.nixlore.dev>
References: <493460@nixpkgs.nixlore.dev> <493460.patch.2559b76be186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493460#discussion_r2846558788
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reef/package.nix b/pkgs/by-name/re/reef/package.nix
> @@ -8,16 +8,16 @@
> [...]
>      repo = "reef";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-FP7cnqYIICb4JCYk9ytvSp4yxW+xW2SUVqhELdTGLZQ=";
> +    hash = lib.fakeHash;
>    };
>  
> -  cargoHash = "sha256-UmazwJqsWXQK3bniDLyNCLXHrgrF3iHRPugOAkRzhv8=";
> +  cargoHash = lib.fakeHash;

```suggestion
  cargoHash = "sha256-v/UCabpSt5weUH1+spbQFC4MCOozLXhmN/pEUZCVH84=";
```
