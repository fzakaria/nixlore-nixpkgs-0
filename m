From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lean: fix build with CMake 4.0
Date: Thu, 09 Oct 2025 16:55:08 +0000
Message-ID: <450357.rc2417387928@nixpkgs.nixlore.dev>
In-Reply-To: <450357.patch.4eb326620ada@nixpkgs.nixlore.dev>
References: <450357@nixpkgs.nixlore.dev> <450357.patch.4eb326620ada@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450357#discussion_r2417387928
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lean/package.nix b/pkgs/by-name/le/lean/package.nix
> @@ -10,7 +10,7 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "lean";
> -  version = "3.51.0";
> +  version = "3.101.0";

This seems wrong, you changed the version but not the hash.
