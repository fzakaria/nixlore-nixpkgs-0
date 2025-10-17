From: "Acture" <Acture@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Fri, 17 Oct 2025 00:48:11 +0000
Message-ID: <452306.rc2437929183@nixpkgs.nixlore.dev>
In-Reply-To: <452306.rc2436777182@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev> <452306.rc2436777182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#discussion_r2437929183
X-GitHub-Login: Acture
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -707,7 +712,13 @@ stdenvNoCC.mkDerivation {
>            if isArocc then "I" else "idirafter"
>          }" "${libc_dev}${libc.incdir or "/include"}" >> $out/nix-support/libc-cflags
>        ''
> -      + optionalString isGNU ''
> +      + optionalString isGNU ''''

Fixed, it was a mistake.
