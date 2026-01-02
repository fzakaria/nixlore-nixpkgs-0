From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroc-ice: fix build failure of forked mcpp
Date: Fri, 02 Jan 2026 20:32:23 +0000
Message-ID: <475929.rc2658362314@nixpkgs.nixlore.dev>
In-Reply-To: <475929.patch.72b516c21688@nixpkgs.nixlore.dev>
References: <475929@nixpkgs.nixlore.dev> <475929.patch.72b516c21688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475929#discussion_r2658362314
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zeroc-ice/package.nix b/pkgs/by-name/ze/zeroc-ice/package.nix
> @@ -2,32 +2,39 @@
>    stdenv,
>    lib,
>    fetchFromGitHub,
> +  fetchpatch2,

Not needed anymore since we're vendoring patches now
