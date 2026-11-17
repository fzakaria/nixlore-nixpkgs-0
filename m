From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_lagrange:_1.21.2_=E2=86=92_2.0.3?=
Date: Tue, 17 Nov 2026 14:04:28 +0000
Message-ID: <584925.rc4600639389@nixpkgs.nixlore.dev>
In-Reply-To: <584925.rc4598989171@nixpkgs.nixlore.dev>
References: <584925@nixpkgs.nixlore.dev> <584925.rc4598989171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584925#discussion_r4600639389
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lagrange/package.nix b/pkgs/by-name/la/lagrange/package.nix
> @@ -22,13 +25,13 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "lagrange";
> -  version = "1.21.2";
> +  version = "2.0.3";
>  
>    src = fetchFromGitHub {

Both are mirrors of git.skyjake.fi, we switched away from git.skyjake.fi because we're having trouble accessing it. Generally I would prefer using github, but sealcurses and the_Foundation are mirrored only on codeberg.
