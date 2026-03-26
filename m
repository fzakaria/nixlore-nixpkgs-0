From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monkeys-audio: add an updater script, drop `-std=` override
Date: Thu, 26 Mar 2026 06:42:59 +0000
Message-ID: <501232.rc2992812886@nixpkgs.nixlore.dev>
In-Reply-To: <501232.patch.1c305889674f@nixpkgs.nixlore.dev>
References: <501232@nixpkgs.nixlore.dev> <501232.patch.1c305889674f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501232#discussion_r2992812886
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monkeys-audio/package.nix b/pkgs/by-name/mo/monkeys-audio/package.nix
> @@ -15,15 +16,24 @@ stdenv.mkDerivation (finalAttrs: {
>      stripRoot = false;
>    };
>  
> -  env.NIX_CFLAGS_COMPILE = toString [
> -    # Otherwise, >> related build errors are encountered
> -    "-std=c++11"
> -  ];
> -

This should be a separate commit.
