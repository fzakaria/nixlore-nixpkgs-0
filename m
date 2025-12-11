From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fooyin: add patch for Qt 6.10.1 compatibility
Date: Thu, 11 Dec 2025 02:48:58 +0000
Message-ID: <469724.rc2608924752@nixpkgs.nixlore.dev>
In-Reply-To: <469724.patch.620a930b45b8@nixpkgs.nixlore.dev>
References: <469724@nixpkgs.nixlore.dev> <469724.patch.620a930b45b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469724#discussion_r2608924752
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fooyin/package.nix b/pkgs/by-name/fo/fooyin/package.nix
> @@ -77,6 +77,11 @@ stdenv.mkDerivation (finalAttrs: {
>        url = "https://github.com/fooyin/fooyin/commit/7b171c0da2b9289468696424fe51f76e1c365bb5.patch";
>        hash = "sha256-Uvggz2F6DuWYAg20qi8uHkshzCnTLrchambQ/yDyIfA=";
>      })
> +    (fetchpatch {
> +      name = "fix-compatibility-with-qt-6.10.1.patch";

Please vendor this patch as it's in a PR
