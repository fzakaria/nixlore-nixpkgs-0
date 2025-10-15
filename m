From: "puiyq" <puiyq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Packaged sglauncher from SGDE
Date: Wed, 15 Oct 2025 14:58:30 +0000
Message-ID: <452256.rc2432912298@nixpkgs.nixlore.dev>
In-Reply-To: <452256.patch.c5a7d0ef7e17@nixpkgs.nixlore.dev>
References: <452256@nixpkgs.nixlore.dev> <452256.patch.c5a7d0ef7e17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452256#discussion_r2432912298
X-GitHub-Login: puiyq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sg/sgde/sglauncher/package.nix b/pkgs/by-name/sg/sgde/sglauncher/package.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, fetchgit, pkgs, }:

should not use pkgs, use the attr directly
