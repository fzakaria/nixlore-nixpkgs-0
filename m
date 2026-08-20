From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qman: better darwin support, respect /etc/xdg/qman/qman.conf
Date: Thu, 20 Aug 2026 00:22:47 +0000
Message-ID: <548732.rc3817730471@nixpkgs.nixlore.dev>
In-Reply-To: <548732.rc3754250073@nixpkgs.nixlore.dev>
References: <548732@nixpkgs.nixlore.dev> <548732.rc3754250073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548732#discussion_r3817730471
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qm/qman/package.nix b/pkgs/by-name/qm/qman/package.nix
> @@ -56,14 +105,40 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    Here's where we remember to remove the qman.conf file at our new
> +    configdir, so that way /etc/xdg/qman/qman.conf and
> +    /etc/qman/qman.conf will work.  That file does tweak a few
> +    settings away from their defaults, but that means it better
> +    matches its documentation (e.g. qman docs say mouse support is
> +    disabled by default, but the sample qman.conf file it installs
> +    enables it).
> +  */

Ok I rewrote them to be shorter.
