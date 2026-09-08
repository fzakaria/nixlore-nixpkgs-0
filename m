From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yaml-cpp: 0.8.0 -> 0.9.0
Date: Tue, 08 Sep 2026 04:03:18 +0000
Message-ID: <560590.rc3954204162@nixpkgs.nixlore.dev>
In-Reply-To: <560590.patch.a67ab679ce03@nixpkgs.nixlore.dev>
References: <560590@nixpkgs.nixlore.dev> <560590.patch.a67ab679ce03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560590#discussion_r3954204162
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spaghettikart/package.nix b/pkgs/by-name/sp/spaghettikart/package.nix
> @@ -4,7 +4,6 @@
>    applyPatches,
>    writeTextFile,
>    fetchurl,
> -  fetchpatch,

Can also drop `fetchpatch` in `starship-sf64` actually.
