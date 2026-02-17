From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kdePackages: Plasma 6.5.5 -> 6.6
Date: Tue, 17 Feb 2026 12:58:23 +0000
Message-ID: <479797.rc2816914180@nixpkgs.nixlore.dev>
In-Reply-To: <479797.rc2816896513@nixpkgs.nixlore.dev>
References: <479797@nixpkgs.nixlore.dev> <479797.rc2816896513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479797#discussion_r2816914180
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/plasma/spectacle/default.nix b/pkgs/kde/plasma/spectacle/default.nix
> @@ -1,9 +1,15 @@
> [...]
>    qtwayland,
>    qtmultimedia,
>    opencv,
> +  tesseractLanguages ? [ ],
> +  tesseract5,
>  }:
> +let
> +  tesseract = (tesseract5.override { enableLanguages = tesseractLanguages; });

https://github.com/NixOS/nixpkgs/pull/491386
