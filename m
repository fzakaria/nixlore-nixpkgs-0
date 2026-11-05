From: "vassilit" <vassilit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_rmlint:_2.10.2_=E2=86=92_2.11.0?=
Date: Thu, 05 Nov 2026 09:25:35 +0000
Message-ID: <583508.rc4478675800@nixpkgs.nixlore.dev>
In-Reply-To: <583508.patch.b000d4fcb5e8@nixpkgs.nixlore.dev>
References: <583508@nixpkgs.nixlore.dev> <583508.patch.b000d4fcb5e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583508#discussion_r4478675800
X-GitHub-Login: vassilit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rm/rmlint/package.nix b/pkgs/by-name/rm/rmlint/package.nix
> @@ -76,19 +73,25 @@ stdenv.mkDerivation (finalAttrs: {
>      substituteInPlace lib/cmdline.c \
>        --replace "__DATE__" "\"Jan  1 1970\"" \
>        --replace "__TIME__" "\"00:00:00\""
> -    substituteInPlace docs/SConscript \
> -      --replace "gzip -c " "gzip -cn "
>    '';
>  
>    # Otherwise tries to access /usr.

The default prefix was changed to /usr/local
