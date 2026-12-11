From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] dasht, fbcat, hr, mwic and 5 more: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 10:05:50 +0000
Message-ID: <600701.rc4886168149@nixpkgs.nixlore.dev>
In-Reply-To: <600701.patch.067b0163c8e2@nixpkgs.nixlore.dev>
References: <600701@nixpkgs.nixlore.dev> <600701.patch.067b0163c8e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600701#discussion_r4886168149
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaft/package.nix b/pkgs/by-name/ya/yaft/package.nix
> @@ -21,7 +22,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
> +  nativeBuildInputs = [
> +    ncurses # tic
> +  ];
> +
> +  buildInputs = [
> +    bashNonInteractive # Shebang of bin/yaft_wall
> +  ];

Doesn't the package automatically patch this?
