From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs.formats.plist: init
Date: Mon, 06 Oct 2025 04:20:49 +0000
Message-ID: <448839.rc2404900104@nixpkgs.nixlore.dev>
In-Reply-To: <448839.rc2404673293@nixpkgs.nixlore.dev>
References: <448839@nixpkgs.nixlore.dev> <448839.rc2404673293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448839#discussion_r2404900104
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -1125,4 +1125,29 @@ optionalAttrs allowAliases aliases
>      else
>        throw "pkgs.formats.xml: Unknown format: ${format}";
>  
> +  plist =

I'm inclined to be consistent with lib.generators.toPlist.

Apple also uses plist as name of the manual page: [plist(5)](x-man-page://5/plist).
