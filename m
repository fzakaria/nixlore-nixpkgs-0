From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: propagate libxcursor
Date: Sat, 21 Mar 2026 04:51:16 +0000
Message-ID: <501661.rc2969085355@nixpkgs.nixlore.dev>
In-Reply-To: <501661.patch.fea8551aa01c@nixpkgs.nixlore.dev>
References: <501661@nixpkgs.nixlore.dev> <501661.patch.fea8551aa01c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501661#discussion_r2969085355
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
> @@ -217,9 +216,10 @@ stdenv.mkDerivation (finalAttrs: {
>    ]
>    ++ lib.optionals stdenv.hostPlatform.isLinux [
>      libx11
> +    libxcursor
>      gl2ps
>    ]

need condition for vtk_9_5
