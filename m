From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: 2.4.9 -> 2.5.19
Date: Mon, 27 Apr 2026 12:46:02 +0000
Message-ID: <435641.rc3147367521@nixpkgs.nixlore.dev>
In-Reply-To: <435641.patch.39c6bc5a3c1d@nixpkgs.nixlore.dev>
References: <435641@nixpkgs.nixlore.dev> <435641.patch.39c6bc5a3c1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435641#discussion_r3147367521
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnupg/24.nix b/pkgs/tools/security/gnupg/24.nix
> @@ -36,11 +36,11 @@ assert guiSupport -> !enableMinimal;
>  
>  stdenv.mkDerivation rec {
>    pname = "gnupg";
> -  version = "2.4.9";
> +  version = "2.5.18";

`24.nix` is for GnuPG 2.4. Whether we want to maintain both `gnupg24` and `gnupg25` or not, we should not point `gnupg24` to GnuPG 2.5
