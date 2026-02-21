From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cine: init at 1.0.9
Date: Sat, 21 Feb 2026 12:46:22 +0000
Message-ID: <492664.rc2836154531@nixpkgs.nixlore.dev>
In-Reply-To: <492664.rc2836133019@nixpkgs.nixlore.dev>
References: <492664@nixpkgs.nixlore.dev> <492664.rc2836133019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492664#discussion_r2836154531
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/cine/package.nix b/pkgs/by-name/ci/cine/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  gtk4,
> +  libadwaita,
> +  libGL,
> +  pkg-config,
> +  python3,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {

Oh this is so much nicer, thanks!
