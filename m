From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppcheck: remove rules support to drop pcre
Date: Tue, 20 Oct 2026 18:17:56 +0000
Message-ID: <576448.rc4328591555@nixpkgs.nixlore.dev>
In-Reply-To: <576448.rc4327475017@nixpkgs.nixlore.dev>
References: <576448@nixpkgs.nixlore.dev> <576448.rc4327475017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576448#discussion_r4328591555
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cppcheck/package.nix b/pkgs/by-name/cp/cppcheck/package.nix
> @@ -46,15 +43,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ];
>  
>    makeFlags = [
>      "PREFIX=$(out)"
>      "MATCHCOMPILER=yes"
>      "FILESDIR=$(out)/share/cppcheck"
> -    "HAVE_RULES=yes"
> +    "HAVE_RULES=" # Requiest pcre1. See https://github.com/cppcheck-opensource/cppcheck/pull/8382

Whoops :sweat_smile:

No idea how I messed up that much xD
