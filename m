From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] goose-cli: 1.28.0 -> 1.47.0; goose-desktop: init at 1.47.0
Date: Mon, 17 Aug 2026 00:13:57 +0000
Message-ID: <511735.rc3793172975@nixpkgs.nixlore.dev>
In-Reply-To: <511735.patch.b995a29258e0@nixpkgs.nixlore.dev>
References: <511735@nixpkgs.nixlore.dev> <511735.patch.b995a29258e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511735#discussion_r3793172975
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goose-desktop/package.nix b/pkgs/by-name/go/goose-desktop/package.nix
> @@ -0,0 +1,238 @@
> [...]
> +
> +let
> +  nodejs = nodejs_24;
> +  pnpm = pnpm_10.override { nodejs-slim = nodejs; };
> +  electron = electron_43;
> +  # Platform-native optional deps that pnpm's single-arch fixed-output fetch
> +  # can't pull in.
> +  rollupLinuxX64Gnu = fetchurl {

You are sure they are not ommited because of pnpmInstallFlags or prePnpmInstall?
