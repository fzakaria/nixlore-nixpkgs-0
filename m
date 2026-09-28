From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libselinux: 3.10 -> 3.11; restorecond: init at 3.11
Date: Mon, 28 Sep 2026 16:39:17 +0000
Message-ID: <565823.rc4124708361@nixpkgs.nixlore.dev>
In-Reply-To: <565823.rc4117285761@nixpkgs.nixlore.dev>
References: <565823@nixpkgs.nixlore.dev> <565823.rc4117285761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565823#discussion_r4124708361
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/restorecond/package.nix b/pkgs/by-name/re/restorecond/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  glib,
> +  libselinux,
> +  libsepol,
> +  nix-update-script,
> +  pkg-config,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "restorecond";

Awesome, thank you for this :)
