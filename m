From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] various: use stdenv.mkDerivation instead of qt5.mkDerivation
Date: Mon, 26 Jan 2026 13:43:35 +0000
Message-ID: <483875.rc2727664777@nixpkgs.nixlore.dev>
In-Reply-To: <483875.patch.ba38bc4e0a5f@nixpkgs.nixlore.dev>
References: <483875@nixpkgs.nixlore.dev> <483875.patch.ba38bc4e0a5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483875#discussion_r2727664777
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/testdisk/default.nix b/pkgs/tools/system/testdisk/default.nix
> @@ -25,7 +25,7 @@ assert enableQt -> qtbase != null;
>  assert enableQt -> qttools != null;
>  assert enableQt -> qwt != null;

We should clean up those null conditions in a next PR
