From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cemu-ti: platform changes
Date: Sat, 09 Aug 2025 12:18:19 +0000
Message-ID: <432217.rc2264687563@nixpkgs.nixlore.dev>
In-Reply-To: <432217.patch.41cb59b748cc@nixpkgs.nixlore.dev>
References: <432217@nixpkgs.nixlore.dev> <432217.patch.41cb59b748cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432217#discussion_r2264687563
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/cemu-ti/default.nix b/pkgs/applications/science/math/cemu-ti/default.nix
> @@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
>        "x86_64-linux"
>        "x86_64-darwin"
>        "aarch64-linux"
> +      "aarch64-darwin"

Why not just `platforms = lib.platforms.unix;`?
