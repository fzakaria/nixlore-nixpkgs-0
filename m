From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode-desktop: fix build
Date: Wed, 25 Mar 2026 18:21:19 +0000
Message-ID: <503261.rc2990161033@nixpkgs.nixlore.dev>
In-Reply-To: <503261.rc2986139824@nixpkgs.nixlore.dev>
References: <503261@nixpkgs.nixlore.dev> <503261.rc2986139824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503261#discussion_r2990161033
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
> @@ -43,23 +51,28 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> -    libappindicator-gtk3
> -    glib-networking
> -    openssl
> -    webkitgtk_4_1
> -  ];
> -
> -  strictDeps = true;
> +  buildInputs = (

Both lists are optional tho.  That's why the params are outside.
