From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glabels-qt: 0-unstable-2025-12-03 -> 3.99-unstable-2026-05-24 (and add qrencode)
Date: Fri, 18 Sep 2026 22:20:35 +0000
Message-ID: <555360.rc4051126126@nixpkgs.nixlore.dev>
In-Reply-To: <555360.rc4047197683@nixpkgs.nixlore.dev>
References: <555360@nixpkgs.nixlore.dev> <555360.rc4047197683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555360#discussion_r4051126126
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

If the version and tag can be the same, then try it. If that makes it so r-ryantm can do auto-updates. We can revert it in future if this is incorrect. @notklea
