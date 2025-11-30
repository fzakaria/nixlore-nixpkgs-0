From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aliases: use ` consistently, cleanup comments, use warnAlias
Date: Sun, 30 Nov 2025 02:44:58 +0000
Message-ID: <466458.rc2573308190@nixpkgs.nixlore.dev>
In-Reply-To: <466458.patch.6127ebd55c9a@nixpkgs.nixlore.dev>
References: <466458@nixpkgs.nixlore.dev> <466458.patch.6127ebd55c9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466458#discussion_r2573308190
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -246,227 +246,225 @@ mapAliases {
>    # LLVM packages for (integration) testing that should not be used inside Nixpkgs:
>    llvmPackages_latest = llvmPackages_21;
>    llvmPackages_git = (callPackages ../development/compilers/llvm { }).git;
> -  # these are for convenience, not for backward compat., and shouldn't expire until the package is deprecated.
> +  # these are for convenience, not for backward compat., and shouldn’t expire until the package is deprecated.

```suggestion
  # these are for convenience, not for backward compat., and shouldn't expire until the package is deprecated.
```
