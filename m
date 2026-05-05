From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-index: 0.1.9-unstable-2026-04-20 -> 0.1.10
Date: Tue, 05 May 2026 20:24:06 +0000
Message-ID: <507059.rc3191346249@nixpkgs.nixlore.dev>
In-Reply-To: <507059.rc3178684455@nixpkgs.nixlore.dev>
References: <507059@nixpkgs.nixlore.dev> <507059.rc3178684455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507059#discussion_r3191346249
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-index-unwrapped/package.nix b/pkgs/by-name/ni/nix-index-unwrapped/package.nix
> @@ -6,22 +6,26 @@
> [...]
>  
> -  cargoHash = "sha256-2Ar7mj9r5eKdbXDC4+jSWG7HvGFTeowEPt2SBM6a6e4=";
> +  cargoHash = "sha256-9xzC5PE2nyEtbhWGagCX2yZ0/tfo2v3fatnNU+GdVH8=";
>  
> -  nativeBuildInputs = [ pkg-config ];
> +  nativeBuildInputs = [
> +    pkg-config
> +    versionCheckHook

Fixed, thank you!  I've also corrected it in `nix-index`, where the hook wasn't actually being run at all.
