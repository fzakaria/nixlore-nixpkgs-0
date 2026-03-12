From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenvAdapters: add `overrideMkDerivationArgs`
Date: Thu, 12 Mar 2026 19:00:06 +0000
Message-ID: <496862.rc2926728871@nixpkgs.nixlore.dev>
In-Reply-To: <496862.patch.3c4cf6301aef@nixpkgs.nixlore.dev>
References: <496862@nixpkgs.nixlore.dev> <496862.patch.3c4cf6301aef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496862#discussion_r2926728871
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -215,6 +215,23 @@ rec {
> [...]
>      });
>  
> +  /*
> +    Modify a stdenv so as to extend `mkDerivation`'s arguments.
> +    A stronger version of `addAttrsToDerivation`.
> +
> +    Example:
> +      requestCcache =

```suggestion
      requireCcache =
```
