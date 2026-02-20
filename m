From: "Mr-Banana-Egg" <Mr-Banana-Egg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtk-nocsd: create package and add mrbananaegg as maintainer
Date: Fri, 20 Feb 2026 07:28:33 +0000
Message-ID: <492094.rc2831809707@nixpkgs.nixlore.dev>
In-Reply-To: <492094.rc2828575285@nixpkgs.nixlore.dev>
References: <492094@nixpkgs.nixlore.dev> <492094.rc2828575285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492094#discussion_r2831809707
X-GitHub-Login: Mr-Banana-Egg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtk-nocsd/package.nix b/pkgs/by-name/gt/gtk-nocsd/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [
> +    gtk3
> +    libadwaita
> +    glib
> +    gobject-introspection

I removed `gobject-introspection` and `gtk3` as I thought they where needed but they where not.
