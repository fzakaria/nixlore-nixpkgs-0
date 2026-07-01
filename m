From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-artisan: init at 0-unstable-2025-12-08
Date: Wed, 01 Jul 2026 15:39:19 +0000
Message-ID: <526144.rc3507255046@nixpkgs.nixlore.dev>
In-Reply-To: <526144.patch.ff7e147c1877@nixpkgs.nixlore.dev>
References: <526144@nixpkgs.nixlore.dev> <526144.patch.ff7e147c1877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526144#discussion_r3507255046
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsh-artisan/package.nix b/pkgs/by-name/zs/zsh-artisan/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "zsh-artisan";
> +  version = "0.0.0-unstable-2025-12-08";

```suggestion
  version = "0-unstable-2025-12-08";
```
