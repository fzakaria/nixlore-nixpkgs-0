From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: add comments for patches
Date: Fri, 09 Jan 2026 15:37:06 +0000
Message-ID: <469913.rc2676649623@nixpkgs.nixlore.dev>
In-Reply-To: <469913.rc2676454919@nixpkgs.nixlore.dev>
References: <469913@nixpkgs.nixlore.dev> <469913.rc2676454919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469913#discussion_r2676649623
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/perl/interpreter.nix b/pkgs/development/interpreters/perl/interpreter.nix
> @@ -34,10 +34,42 @@ assert (enableCrypt -> (libxcrypt != null));
>  let
>    crossCompiling = !(stdenv.buildPlatform.canExecute stdenv.hostPlatform);
>    commonPatches = [
> +    # Do not look in /usr etc. for dependencies.
>      ./no-sys-dirs.patch
>    ]
> -  ++ lib.optional stdenv.hostPlatform.isSunOS ./ld-shared.patch

Don't know how that happened, will fix :sweat_smile:
