From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] ace-of-penguins: fix build with gcc 15
Date: Sat, 27 Dec 2025 15:04:21 +0000
Message-ID: <474565.rc2649178711@nixpkgs.nixlore.dev>
In-Reply-To: <474565.rc2649178219@nixpkgs.nixlore.dev>
References: <474565@nixpkgs.nixlore.dev> <474565.rc2649178219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474565#discussion_r2649178711
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/ace-of-penguins/package.nix b/pkgs/by-name/ac/ace-of-penguins/package.nix
> @@ -25,6 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
>      # make-imglib.c:205:5: error: 'return' with no value, in function returning non-void [-Wreturn-mismatch]
>      # imagelib.c:109:17: error: implicit declaration of function 'malloc' [-Wimplicit-function-declaration]
>      ./fix-gcc-14.patch
> +    ./fix-gcc-15.patch

> Is this written by yourself? 

Yes.

> And following previous patterns, you can write error log in the comment above

Sorry I forgot.
