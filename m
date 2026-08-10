From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qman: better darwin support, respect /etc/xdg/qman/qman.conf
Date: Mon, 10 Aug 2026 23:41:53 +0000
Message-ID: <548732.rc3754250073@nixpkgs.nixlore.dev>
In-Reply-To: <548732.patch.0e1121d59bd6@nixpkgs.nixlore.dev>
References: <548732@nixpkgs.nixlore.dev> <548732.patch.0e1121d59bd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548732#discussion_r3754250073
X-GitHub-Login: SuperSandro2000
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

Those two comments are very long, can we condense them a bit?
