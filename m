From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus: more fixes on Darwin
Date: Wed, 25 Feb 2026 02:25:51 +0000
Message-ID: <485980.rc2850474990@nixpkgs.nixlore.dev>
In-Reply-To: <485980.rc2848232873@nixpkgs.nixlore.dev>
References: <485980@nixpkgs.nixlore.dev> <485980.rc2848232873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485980#discussion_r2850474990
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/db/dbus/package.nix b/pkgs/by-name/db/dbus/package.nix
> @@ -56,6 +56,12 @@ stdenv.mkDerivation (finalAttrs: {
>      # We will also just remove installation of empty `${runstatedir}/dbus`
>      # and `${localstatedir}/lib/dbus` since these are useless in the package.
>      ./meson-install-dirs.patch
> +

I made the change and rebased on current staging to eliminate the conflict.
