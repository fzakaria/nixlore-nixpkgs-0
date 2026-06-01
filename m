From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lean4: update leanPackages and lean4 4.29.0/1 -> 4.30.0
Date: Mon, 01 Jun 2026 16:02:58 +0000
Message-ID: <526718.rc3335504422@nixpkgs.nixlore.dev>
In-Reply-To: <526718.patch.a26b66330f6f@nixpkgs.nixlore.dev>
References: <526718@nixpkgs.nixlore.dev> <526718.patch.a26b66330f6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526718#discussion_r3335504422
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lean-modules/lean4/default.nix b/pkgs/development/lean-modules/lean4/default.nix
> @@ -8,16 +8,19 @@
> [...]
>    gmp,
>    cadical,
> +  leangz,
>    pkg-config,
>    libuv,
>    perl,
>    testers,
> +  rustPlatform,

Same.
