From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.bin: inherit arguments from texlive
Date: Tue, 17 Mar 2026 07:30:12 +0000
Message-ID: <499903.rc2944890119@nixpkgs.nixlore.dev>
In-Reply-To: <499903.rc2939042918@nixpkgs.nixlore.dev>
References: <499903@nixpkgs.nixlore.dev> <499903.rc2939042918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499903#discussion_r2944890119
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
> @@ -651,7 +652,7 @@ rec {
>        "--disable-debug"
>      ];
>  
> -    GS = "${ghostscript}/bin/gs";
> +    GS = "${ghostscript_headless}/bin/gs";

Sure, `lib.getExe` is better, thanks.
