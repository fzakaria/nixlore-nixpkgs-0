From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] spice-gtk: 0.42 -> 0.43; split into spice-glib and spice-gtk
Date: Sun, 16 Aug 2026 14:51:59 +0000
Message-ID: <550821.rc3792021222@nixpkgs.nixlore.dev>
In-Reply-To: <550821.patch.a3932d01b65e@nixpkgs.nixlore.dev>
References: <550821@nixpkgs.nixlore.dev> <550821.patch.a3932d01b65e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550821#discussion_r3792021222
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spice-glib/package.nix b/pkgs/by-name/sp/spice-glib/package.nix
> @@ -1,3 +1,5 @@
> +# NOTE: This package is built without GTK 3 support by default.
> +# It can provides the package `spice-gtk` instead (withGtk=true; see `spice-gtk` in all-packages.nix).

This goes to longDescription
