From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lampghost: init at 0.3.1
Date: Wed, 17 Sep 2025 21:53:31 +0000
Message-ID: <439591.rc2356869749@nixpkgs.nixlore.dev>
In-Reply-To: <439591.patch.17a544d22035@nixpkgs.nixlore.dev>
References: <439591@nixpkgs.nixlore.dev> <439591.patch.17a544d22035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439591#discussion_r2356869749
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lampghost/package.nix b/pkgs/by-name/la/lampghost/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +    npmHooks.npmConfigHook
> +    copyDesktopItems
> +    # Ensure pkg-config in strict deps setups finds webkit2gtk-4.1.pc
> +    webkitgtk_4_1
> +    gtk4
> +    libsoup_3
> +    gtk3
> +    glib-networking

They seem to belong in buildInputs.Having both GTK4 and GTK3 added at the same time looks a bit odd.
