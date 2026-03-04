From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rsshub: 0-unstable-2025-11-28 -> 0-unstable-2026-03-03
Date: Wed, 04 Mar 2026 01:20:05 +0000
Message-ID: <494785.rc2881303895@nixpkgs.nixlore.dev>
In-Reply-To: <494785.patch.e636ec423b22@nixpkgs.nixlore.dev>
References: <494785@nixpkgs.nixlore.dev> <494785.patch.e636ec423b22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494785#discussion_r2881303895
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rsshub/package.nix b/pkgs/by-name/rs/rsshub/package.nix
> @@ -75,7 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
>        new features and bug fixes.
>      '';
>      homepage = "https://docs.rsshub.app";
> -    license = lib.licenses.mit;
> +    license = lib.licenses.agpl3Only;

Note: license changed in https://github.com/DIYgod/RSSHub/commit/0db4c9cef92beb8fd3b97cbed1f4af147096753b.
