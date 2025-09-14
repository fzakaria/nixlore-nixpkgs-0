From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yopass: init at 14.2.0
Date: Sun, 14 Sep 2025 00:49:28 +0000
Message-ID: <442730.rc2347042736@nixpkgs.nixlore.dev>
In-Reply-To: <442730.patch.5ba89d5ce2e0@nixpkgs.nixlore.dev>
References: <442730@nixpkgs.nixlore.dev> <442730.patch.5ba89d5ce2e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442730#discussion_r2347042736
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yopass/package.nix b/pkgs/by-name/yo/yopass/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  buildGoModule,
> +  callPackage,
> +  fetchFromGitHub,
> +  makeBinaryWrapper,
> +  lib,
> +  nix-update-script,
> +}:
> +buildGoModule (finalAttrs: rec {

```suggestion
buildGoModule (finalAttrs: {
```
