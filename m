From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readeck: 0.21.5 -> 0.22.2
Date: Sun, 22 Mar 2026 18:17:49 +0000
Message-ID: <496524.rc2971872340@nixpkgs.nixlore.dev>
In-Reply-To: <496524.patch.2798f78504ea@nixpkgs.nixlore.dev>
References: <496524@nixpkgs.nixlore.dev> <496524.patch.2798f78504ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496524#discussion_r2971872340
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readeck/package.nix b/pkgs/by-name/re/readeck/package.nix
> @@ -2,21 +2,22 @@
> [...]
>    nodejs_22,
>    npmHooks,
>    python3,
> +  nix-update-script,
>  }:
>  
> -buildGoModule (finalAttrs: {
> +buildGoLatestModule (finalAttrs: {

```suggestion
buildGo126Module (finalAttrs: {
```
