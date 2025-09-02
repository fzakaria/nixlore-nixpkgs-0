From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencascade-occt: add optional vtk dependency
Date: Tue, 02 Sep 2025 06:00:55 +0000
Message-ID: <433252.rc2314992109@nixpkgs.nixlore.dev>
In-Reply-To: <433252.rc2314808167@nixpkgs.nixlore.dev>
References: <433252@nixpkgs.nixlore.dev> <433252.rc2314808167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433252#discussion_r2314992109
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencascade-occt/package.nix b/pkgs/by-name/op/opencascade-occt/package.nix
> @@ -13,6 +13,8 @@
>    libXext,
>    libXmu,
>    libXi,
> +  vtk,
> +  withVtk ? false,

> Hmm, seems like `finalAttrs.finalPackage.override` doesn't exist. I would prefer to still avoid adding `opencascade-occt` as an input because that way the passthru is restricted to the one version behind that attribute.

Sorry, my mistake, we can not override finalPackage
