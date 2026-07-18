From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keymapper: add darwin support
Date: Sat, 18 Jul 2026 20:10:21 +0000
Message-ID: <534688.rc3609109629@nixpkgs.nixlore.dev>
In-Reply-To: <534688.patch.5ff04120cefa@nixpkgs.nixlore.dev>
References: <534688@nixpkgs.nixlore.dev> <534688.patch.5ff04120cefa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534688#discussion_r3609109629
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keymapper/package.nix b/pkgs/by-name/ke/keymapper/package.nix
> @@ -39,16 +65,61 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;
> +  };
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +
> +    darwinDriverVersion = "6.2.0"; # needs to be updated if karabiner-driverkit changes
> +    darwinDriver =

What exactly is the purpose of this?
