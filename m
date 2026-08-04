From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{shiboken6{,-generator},pyside6}: enable strictDeps, structuredAttrs, fix cross
Date: Tue, 04 Aug 2026 21:25:57 +0000
Message-ID: <526288.rc3716300380@nixpkgs.nixlore.dev>
In-Reply-To: <526288.patch.a10341b23e56@nixpkgs.nixlore.dev>
References: <526288@nixpkgs.nixlore.dev> <526288.patch.a10341b23e56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526288#discussion_r3716300380
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shiboken6-generator/default.nix b/pkgs/development/python-modules/shiboken6-generator/default.nix
> @@ -33,14 +33,16 @@ stdenv'.mkDerivation (finalAttrs: {
>        ps.packaging
>        ps.setuptools
>      ]))
> +    python.pkgs.qt6.qtbase

Could you explain this diff? in the commit message . Usually `qtbase` is found in `buildInputs`.
