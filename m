From: "iWisp360" <iWisp360@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] wpewebkit,webkitgtk_{6_0,4_1}: refactor to unified common.nix; add webkit WPE Port
Date: Sun, 22 Mar 2026 00:13:01 +0000
Message-ID: <501400.rc2970591877@nixpkgs.nixlore.dev>
In-Reply-To: <501400.rc2970169376@nixpkgs.nixlore.dev>
References: <501400@nixpkgs.nixlore.dev> <501400.rc2970169376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501400#discussion_r2970591877
X-GitHub-Login: iWisp360
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkit/common.nix b/pkgs/development/libraries/webkit/common.nix
> @@ -76,17 +76,32 @@
> [...]
>    testers,
>    fetchpatch,
> +  libwpe,
> +  useGtkPort,
> +  meta,
> +  abiVersion ? "6.0",
> +  libjpeg,
> +  ...

Compilation actually requires gobject-introspection and gi-docgen
