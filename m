From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-user-share: Fix cross
Date: Mon, 18 Aug 2025 12:19:06 +0000
Message-ID: <434579.rc2282237597@nixpkgs.nixlore.dev>
In-Reply-To: <434579.rc2282035902@nixpkgs.nixlore.dev>
References: <434579@nixpkgs.nixlore.dev> <434579.rc2282035902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434579#discussion_r2282237597
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-user-share/package.nix b/pkgs/by-name/gn/gnome-user-share/package.nix
> @@ -78,6 +78,14 @@ stdenv.mkDerivation (finalAttrs: {
>      glib
>    ];
>  
> +  postPatch = lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''

Thanks, didn't know that
