From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman-desktop: disable pnpm auto-bump & derive `.desktop` entry
Date: Sun, 07 Jun 2026 05:10:47 +0000
Message-ID: <527041.rc3368791072@nixpkgs.nixlore.dev>
In-Reply-To: <527041.rc3366263256@nixpkgs.nixlore.dev>
References: <527041@nixpkgs.nixlore.dev> <527041.rc3366263256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527041#discussion_r3368791072
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/podman-desktop/package.nix b/pkgs/by-name/po/podman-desktop/package.nix
> @@ -51,11 +49,9 @@ stdenv.mkDerivation (finalAttrs: {
>  
>          new_node_major="$(get_major_version '.engines.node')"
>          new_electron_major="$(get_major_version '.devDependencies.electron')"
> -        new_pnpm_major="$(get_major_version '.packageManager')"
>  
>          sed -i -E "s/nodejs_[0-9]+/nodejs_$new_node_major/g" "$PKG_FILE"
>          sed -i -E "s/electron_[0-9]+/electron_$new_electron_major/g" "$PKG_FILE"
> -        sed -i -E "s/pnpm_[0-9]+/pnpm_$new_pnpm_major/g" "$PKG_FILE"

Thanks for clarifying. I've applied the feedback. 🫡
