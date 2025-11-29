From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arandr: spring cleaning
Date: Sat, 29 Nov 2025 20:02:21 +0000
Message-ID: <466324.rc2573165994@nixpkgs.nixlore.dev>
In-Reply-To: <466324.rc2573160518@nixpkgs.nixlore.dev>
References: <466324@nixpkgs.nixlore.dev> <466324.rc2573160518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466324#discussion_r2573165994
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arandr/package.nix b/pkgs/by-name/ar/arandr/package.nix
> @@ -62,7 +75,7 @@ buildPythonApplication rec {
>      changelog = "https://gitlab.com/arandr/arandr/-/blob/${src.tag}/ChangeLog";
>      description = "Simple visual front end for XRandR";
>      homepage = "https://christian.amsuess.com/tools/arandr/";
> -    license = lib.licenses.gpl3;
> +    license = lib.licenses.gpl3Plus;

Gitlab (and other forges) only recognizes the LICENSE/COPYING contents, which are identical for `GPL-*-only` and `GPL-*-or-later`, the actual difference comes from headers in code files and/or clarifications from the author
