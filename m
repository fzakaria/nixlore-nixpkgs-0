From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/services.dictd: init gcide at 0.54
Date: Fri, 25 Jul 2025 23:02:02 +0000
Message-ID: <427615.rc2232152503@nixpkgs.nixlore.dev>
In-Reply-To: <427615.r3056982886@nixpkgs.nixlore.dev>
References: <427615@nixpkgs.nixlore.dev> <427615.r3056982886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427615#discussion_r2232152503
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libmaa/default.nix b/pkgs/by-name/li/libmaa/default.nix
> @@ -6,7 +6,7 @@
>  }:
>  
>  stdenv.mkDerivation rec {
> -  version = "1.3.2";
> +  version = "1.5.1";

Hash was not updated in src below, so this is definitely wrong.

cc maintainer @sikmir
