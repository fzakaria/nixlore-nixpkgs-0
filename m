From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ycmd: unstable-2023-11-06 -> unstable-2025-06-16
Date: Mon, 11 Aug 2025 03:30:37 +0000
Message-ID: <430772.rc2265604806@nixpkgs.nixlore.dev>
In-Reply-To: <430772.patch.4d48a4e93b9f@nixpkgs.nixlore.dev>
References: <430772@nixpkgs.nixlore.dev> <430772.patch.4d48a4e93b9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430772#discussion_r2265604806
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yc/ycmd/package.nix b/pkgs/by-name/yc/ycmd/package.nix
> @@ -21,15 +21,14 @@
>  
>  stdenv.mkDerivation {
>    pname = "ycmd";
> -  version = "0-unstable-2023-11-06";
> -  disabled = !python3.isPy3k;
> +  version = "unstable-2025-06-16";

ah yes, you shouldn't remove the 0, the current versioning convention says it should be there: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
