From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: init at 0.4.5
Date: Tue, 20 Jan 2026 23:36:44 +0000
Message-ID: <475728.rc2710439140@nixpkgs.nixlore.dev>
In-Reply-To: <475728.rc2706467637@nixpkgs.nixlore.dev>
References: <475728@nixpkgs.nixlore.dev> <475728.rc2706467637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475728#discussion_r2710439140
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pince/package.nix b/pkgs/by-name/pi/pince/package.nix
> @@ -0,0 +1,186 @@
> [...]
> +  gdb,
> +  qt6,
> +  gtk3,
> +  gobject-introspection,
> +}:
> +
> +let
> +  libptrscan = rustPlatform.buildRustPackage {

Since it's PINCE-specific, just move it inside the main derivation body and use finalAttrs to refer to it.
