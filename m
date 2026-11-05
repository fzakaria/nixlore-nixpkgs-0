From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_rmlint:_2.10.2_=E2=86=92_2.11.0?=
Date: Thu, 05 Nov 2026 19:45:15 +0000
Message-ID: <583508.rc4485220706@nixpkgs.nixlore.dev>
In-Reply-To: <583508.rc4478675800@nixpkgs.nixlore.dev>
References: <583508@nixpkgs.nixlore.dev> <583508.rc4478675800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583508#discussion_r4485220706
X-GitHub-Login: k0ral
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

Updated.
