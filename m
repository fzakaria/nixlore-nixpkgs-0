From: "mrtnvgr" <mrtnvgr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hamburger: init at 0-unstable-2026-03-21
Date: Sun, 07 Dec 2025 15:07:46 +0000
Message-ID: <468672.rc2596372130@nixpkgs.nixlore.dev>
In-Reply-To: <468672.rc2596370175@nixpkgs.nixlore.dev>
References: <468672@nixpkgs.nixlore.dev> <468672.rc2596370175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468672#discussion_r2596372130
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hamburger/package.nix b/pkgs/by-name/ha/hamburger/package.nix
> @@ -0,0 +1,178 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "hamburger";
> +  version = "0.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "Davit-G";
> +    repo = "Hamburger";
> +    rev = "2ce592c165b00aaf42edaa0af7aed0cbe7df27fe";

Oops, forgot to change the version before submiting, thanks for pointing this out. I believe that current unstable has a bunch of cool features/fixes, let's package it.
