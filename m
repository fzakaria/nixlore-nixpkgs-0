From: "benjajaja" <benjajaja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdfried: 0.15.0 -> 0.20.1
Date: Thu, 14 May 2026 19:04:29 +0000
Message-ID: <516756.rc3243632532@nixpkgs.nixlore.dev>
In-Reply-To: <516756.rc3241345779@nixpkgs.nixlore.dev>
References: <516756@nixpkgs.nixlore.dev> <516756.rc3241345779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516756#discussion_r3243632532
X-GitHub-Login: benjajaja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdfried/package.nix b/pkgs/by-name/md/mdfried/package.nix
> @@ -2,20 +2,39 @@
> [...]
> +  chafa,
> +  glib,
>  }:
>  
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "mdfried";
> -  version = "0.15.0";
> +  version = "0.19.7";

```
2026-05-14T16:54:26.4814070Z mdfried> thread '<unnamed>' (103071) panicked at /nix/build/nix-5646-2352996470/mdfried-0.20.1-vendor/source-registry-0/system-configuration-0.5.1/src/dynamic_store.rs:154:1:
2026-05-14T16:54:26.4815510Z mdfried> Attempted to create a NULL object.
```
I think that's the real issue here, will try to fix in code.
