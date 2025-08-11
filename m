From: "Daholli" <Daholli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mprisence: init at 1.2.4
Date: Mon, 11 Aug 2025 15:15:31 +0000
Message-ID: <432838.rc2267097480@nixpkgs.nixlore.dev>
In-Reply-To: <432838.patch.0c08b21a7484@nixpkgs.nixlore.dev>
References: <432838@nixpkgs.nixlore.dev> <432838.patch.0c08b21a7484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432838#discussion_r2267097480
X-GitHub-Login: Daholli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mprisence/package.nix b/pkgs/by-name/mp/mprisence/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  rustPlatform,
> +  fetchFromGitHub,
> +  pkg-config,
> +  dbus,
> +  openssl,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

Does buildRustPackage support the `(finalAttrs: {` style?
