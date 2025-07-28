From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/display-managers: tty1 everywhere
Date: Mon, 28 Jul 2025 02:55:13 +0000
Message-ID: <428972.rc2234495310@nixpkgs.nixlore.dev>
In-Reply-To: <428972.patch.431a97618296@nixpkgs.nixlore.dev>
References: <428972@nixpkgs.nixlore.dev> <428972.patch.431a97618296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428972#discussion_r2234495310
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gd/gdm/package.nix b/pkgs/by-name/gd/gdm/package.nix
> @@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
>    mesonFlags = [
>      "-Dgdm-xsession=true"
>      # TODO: Setup a default-path? https://gitlab.gnome.org/GNOME/gdm/-/blob/6fc40ac6aa37c8ad87c32f0b1a5d813d34bf7770/meson_options.txt#L6
> -    "-Dinitial-vt=${finalAttrs.passthru.initialVT}"
> +    "-Dinitial-vt=1"

(as with SDDM)
