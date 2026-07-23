From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mysql-shell: use system packages for building
Date: Thu, 23 Jul 2026 12:17:06 +0000
Message-ID: <543743.rc3637996049@nixpkgs.nixlore.dev>
In-Reply-To: <543743.patch.b99fef8fd580@nixpkgs.nixlore.dev>
References: <543743@nixpkgs.nixlore.dev> <543743.patch.b99fef8fd580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543743#discussion_r3637996049
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mysql-shell/9.nix b/pkgs/development/tools/mysql-shell/9.nix
> @@ -142,6 +139,8 @@ stdenv.mkDerivation (finalAttrs: {
>        "-DWITH_LZ4=system"
>        "-DWITH_ZLIB=system"
>        "-DWITH_PROTOBUF=system"
> +      "-DWITH_SSL=system"
> +      "-DWITH_CURL=system"

Same question here
