From: "scottstephens" <scottstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/tpm2, tpm2-tss, tpm2-pytss: improve usability of TPM2 FAPI
Date: Fri, 12 Sep 2025 03:07:21 +0000
Message-ID: <440251.rc2342825239@nixpkgs.nixlore.dev>
In-Reply-To: <440251.rc2342490683@nixpkgs.nixlore.dev>
References: <440251@nixpkgs.nixlore.dev> <440251.rc2342490683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440251#discussion_r2342825239
X-GitHub-Login: scottstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tpm2-tss/default.nix b/pkgs/development/libraries/tpm2-tss/default.nix
> @@ -113,6 +113,8 @@ stdenv.mkDerivation (finalAttrs: {
>          --replace-fail '"libtpms.so"' '"${libtpms.out}/lib/libtpms.so"' \
>          --replace-fail '"libtpms.so.0"' '"${libtpms.out}/lib/libtpms.so.0"'
>      done
> +    substituteInPlace src/tss2-fapi/ifapi_config.c \

true
