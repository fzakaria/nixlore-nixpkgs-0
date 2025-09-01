From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pbc: init at 1.0.0
Date: Mon, 01 Sep 2025 09:07:56 +0000
Message-ID: <439102.rc2313358624@nixpkgs.nixlore.dev>
In-Reply-To: <439102.patch.87c2d6a4f689@nixpkgs.nixlore.dev>
References: <439102@nixpkgs.nixlore.dev> <439102.patch.87c2d6a4f689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439102#discussion_r2313358624
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pb/pbc/package.nix b/pkgs/by-name/pb/pbc/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  LEX = "flex";
> +  LEXLIB = "-lfl";
> +  ac_cv_lib_fl_yywrap = "yes";
> +
> +  meta = with lib; {
> +    description = "Pairing-based cryptography library by Stanford";
> +    homepage = "https://crypto.stanford.edu/pbc/";
> +    license = licenses.gpl2;

`gpl2` (Nix variable, not the license) is deprecated, you must specify whether it's gpl2Only or gpl2Plus (GPL-2.0-or-later)
