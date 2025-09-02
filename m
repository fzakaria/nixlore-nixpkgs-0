From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencascade-occt: add optional vtk dependency
Date: Tue, 02 Sep 2025 06:02:24 +0000
Message-ID: <433252.rc2314994234@nixpkgs.nixlore.dev>
In-Reply-To: <433252.rc2314808167@nixpkgs.nixlore.dev>
References: <433252@nixpkgs.nixlore.dev> <433252.rc2314808167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433252#discussion_r2314994234
X-GitHub-Login: tnytown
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

Please take a look at dc58610bab5e9340e8febbd0e454321dd9e63d21
