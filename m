From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crow-translate: 3.1.0 -> 4.0.2
Date: Tue, 09 Sep 2025 17:46:28 +0000
Message-ID: <441512.rc2334345256@nixpkgs.nixlore.dev>
In-Reply-To: <441512.rc2334333588@nixpkgs.nixlore.dev>
References: <441512@nixpkgs.nixlore.dev> <441512.rc2334333588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441512#discussion_r2334345256
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crow-translate/package.nix b/pkgs/by-name/cr/crow-translate/package.nix
> @@ -1,69 +1,74 @@
> [...]
> -  leptonica,
> -  libsForQt5,
> -  qt5,
> -  tesseract4,
> -  gst_all_1,
> -  testers,
> -}:
> +{ lib, stdenv, fetchFromGitLab, cmake, extra-cmake-modules, leptonica, qt6

> is that nixfmt-rfc-style? I guess I had nixfmt-classic set up

See https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#formatting
