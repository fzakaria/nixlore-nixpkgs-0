From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyne: init at 1.11.4-unstable-2025-10-10
Date: Thu, 26 Nov 2026 12:40:35 +0000
Message-ID: <587907.rc4708476089@nixpkgs.nixlore.dev>
In-Reply-To: <587907.patch.5b77dad248a2@nixpkgs.nixlore.dev>
References: <587907@nixpkgs.nixlore.dev> <587907.patch.5b77dad248a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587907#discussion_r4708476089
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyne/package.nix b/pkgs/by-name/hy/hyne/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  buildInputs = [
> +    qt6.qt5compat
> +    qt6.qtbase
> +    zlib
> +  ];
> +
> +  cmakeFlags = [ (lib.cmakeBool "ENABLE_JP_ENCODING" true) ];

This is ON by default, doesn't hurt to be explicit though.
