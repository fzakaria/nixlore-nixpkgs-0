From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: mark linux as broken
Date: Fri, 30 Jan 2026 19:40:53 +0000
Message-ID: <484305.rc2747710764@nixpkgs.nixlore.dev>
In-Reply-To: <484305.patch.0c655bc019f0@nixpkgs.nixlore.dev>
References: <484305@nixpkgs.nixlore.dev> <484305.patch.0c655bc019f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484305#discussion_r2747710764
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/compiler/default.nix b/pkgs/development/compilers/swift/compiler/default.nix
> @@ -802,6 +802,7 @@ stdenv.mkDerivation {
>      teams = [ lib.teams.swift ];
>      license = lib.licenses.asl20;
>      platforms = with lib.platforms; linux ++ darwin;
> +    broken = true; # See https://github.com/NixOS/nixpkgs/issues/483584#issuecomment-3803535265 more infromation

nit:

```suggestion
    broken = true; # See https://github.com/NixOS/nixpkgs/issues/483584#issuecomment-3803535265 more information
```
