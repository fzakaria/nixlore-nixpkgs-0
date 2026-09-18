From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glabels-qt: 0-unstable-2025-12-03 -> 3.99-unstable-2026-05-24 (and add qrencode)
Date: Fri, 18 Sep 2026 13:35:28 +0000
Message-ID: <555360.rc4047197683@nixpkgs.nixlore.dev>
In-Reply-To: <555360.patch.cc8c3f1522e3@nixpkgs.nixlore.dev>
References: <555360@nixpkgs.nixlore.dev> <555360.patch.cc8c3f1522e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555360#discussion_r4047197683
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glabels-qt/package.nix b/pkgs/by-name/gl/glabels-qt/package.nix
> @@ -4,23 +4,31 @@
> [...]
>    qt6,
> +  qrencode,
>  }:
>  
>  stdenv.mkDerivation {
>    pname = "glabels-qt";
> -  version = "unstable-2025-12-03";
> +  version = "3.99-unstable-2026-05-23";

The version here no longer matches the commit message
