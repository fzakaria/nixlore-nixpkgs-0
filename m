From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Fri, 15 Aug 2025 04:43:17 +0000
Message-ID: <427944.rc2278217282@nixpkgs.nixlore.dev>
In-Reply-To: <427944.patch.3ac14a6e49de@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev> <427944.patch.3ac14a6e49de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#discussion_r2278217282
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/clr/default.nix b/pkgs/development/rocm-modules/6/clr/default.nix
> @@ -52,10 +52,53 @@ let
> [...]
> +      "gfx906"
> +      "gfx908"
> +      "gfx90a"
> +    ];
> +    "gfx9-4-generic" = [
> +      "gfx942" # 7.x "gfx950"
> +    ];
> +    "gfx10-1-generic" = [

Nit: why is there a dash between `0` and `1` here? Similarly for `gfx10-3-generic` below?
