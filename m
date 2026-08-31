From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cachix: 1.12.0 -> 1.12.1
Date: Mon, 31 Aug 2026 14:20:12 +0000
Message-ID: <558402.rc3895298598@nixpkgs.nixlore.dev>
In-Reply-To: <558402.patch.51e96de16f65@nixpkgs.nixlore.dev>
References: <558402@nixpkgs.nixlore.dev> <558402.patch.51e96de16f65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558402#discussion_r3895298598
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -3420,13 +3420,13 @@ with haskellLib;
> [...]
> +    version = "1.12.1";
>  
>      src = pkgs.fetchFromGitHub {
>        owner = "cachix";
>        repo = "cachix";
> -      rev = "e3609f93799354c50e4126d6423ede6dd317e2f2";
> -      hash = "sha256-AOhHyBEk8LOiAU9tgmNJPJAKKUVDQFzTNSLe62FPxpY=";
> +      rev = "98093e8eea6c1635ef1337a576fa76f3e8bd4f39";

Nit: why not switch to `tag = ...` ?
