From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.ufmt: cleanup, fix build
Date: Fri, 24 Oct 2025 15:12:48 +0000
Message-ID: <455249.rc2460969382@nixpkgs.nixlore.dev>
In-Reply-To: <455249.patch.032a192de691@nixpkgs.nixlore.dev>
References: <455249@nixpkgs.nixlore.dev> <455249.patch.032a192de691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455249#discussion_r2460969382
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uf/ufmt/package.nix b/pkgs/by-name/uf/ufmt/package.nix
> @@ -0,0 +1 @@
> +{ python3Packages, ... }: with python3Packages; toPythonApplication ufmt

```suggestion
{ python3Packages }: with python3Packages; toPythonApplication ufmt
```
