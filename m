From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] gnupg: 2.4.8 -> 2.4.9, update freepg patches
Date: Tue, 30 Dec 2025 22:11:00 +0000
Message-ID: <475065.rc2653983894@nixpkgs.nixlore.dev>
In-Reply-To: <475065.patch.88088f7841b1@nixpkgs.nixlore.dev>
References: <475065@nixpkgs.nixlore.dev> <475065.patch.88088f7841b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475065#discussion_r2653983894
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnupg/24.nix b/pkgs/tools/security/gnupg/24.nix
> @@ -103,6 +104,45 @@ stdenv.mkDerivation rec {
> [...]
> +      hash = "sha256-6+9QtnGufHICS0OOojbJvCdeP5NxC6wjlZqYFNaHows=";
> +      name = "gnupg-2.4-agent-Fix-a-memory-leak";
> +    })
> +
> +    ### gpg.fail
> +
> +    # CVE-2025-68973: gpg.fail/memcpy (from upstream/master 115d138ba599328005c5321c0ef9f00355838ca9, cherry-picked to 2.4 branch)
> +    ./gpg.fail-memcpy-CVE-2025-68973-2.4--gpg-Fix-possible-memory-corruption-in-the-armor-pars.patch

Covered by https://dev.gnupg.org/rG4ecc5122f20e10c17172ed72f4fa46c784b5fb48 in 2.4.9
