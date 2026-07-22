From: "Gabgobie" <Gabgobie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `proton-pass-cli`: Update license
Date: Wed, 22 Jul 2026 19:26:32 +0000
Message-ID: <544324.rc3633185247@nixpkgs.nixlore.dev>
In-Reply-To: <544324.rc3626676241@nixpkgs.nixlore.dev>
References: <544324@nixpkgs.nixlore.dev> <544324.rc3626676241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544324#discussion_r3633185247
X-GitHub-Login: Gabgobie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-pass-cli/package.nix b/pkgs/by-name/pr/proton-pass-cli/package.nix
> @@ -91,7 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
>    meta = {
>      description = "Command-line interface for managing your Proton Pass vaults, items, and secrets";
>      homepage = "https://github.com/protonpass/pass-cli";
> -    license = lib.licenses.unfree;
> +    license = lib.licenses.gpl3Only;

Good catch. I took a quick look around and this also concerns the [`proton-vpn`](https://search.nixos.org/packages?channel=26.05&query=proton#show=proton-vpn) package.

https://github.com/ProtonVPN/proton-vpn-gtk-app/blob/stable/COPYING.md

https://github.com/NixOS/nixpkgs/blob/fd1462031fdee08f65fd0b4c6b64e22239a77870/pkgs/by-name/pr/proton-vpn/package.nix#L10

The other Proton packages seemed to be correct but I didn't spend too much time checking.
