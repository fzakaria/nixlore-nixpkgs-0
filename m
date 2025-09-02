From: "tnytown" <tnytown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencascade-occt: add optional vtk dependency
Date: Tue, 02 Sep 2025 06:26:39 +0000
Message-ID: <433252.rc2315040778@nixpkgs.nixlore.dev>
In-Reply-To: <433252.rc2314808167@nixpkgs.nixlore.dev>
References: <433252@nixpkgs.nixlore.dev> <433252.rc2314808167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433252#discussion_r2315040778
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

as requested, ~~https://github.com/NixOS/nixpkgs/pull/433252/commits/d41bab22fb6fe52e5107f1973d2a892f8e19252a~~ https://github.com/NixOS/nixpkgs/pull/433252/commits/2f4f6327d434a0d9b1da65a9c455316bbd56adc8
