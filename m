From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: Restore use of NixOS-provided exiftool
Date: Fri, 19 Jun 2026 16:18:23 +0000
Message-ID: <533313.rc3443594976@nixpkgs.nixlore.dev>
In-Reply-To: <533313.patch.82fce15e5365@nixpkgs.nixlore.dev>
References: <533313@nixpkgs.nixlore.dev> <533313.patch.82fce15e5365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533313#discussion_r3443594976
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
> @@ -171,9 +171,6 @@ stdenv.mkDerivation (finalAttrs: {
>    buildPhase = ''
>      runHook preBuild
>  
> -    # If exiftool-vendored.pl isn't found, exiftool is searched for on the PATH
> -    rm node_modules/.pnpm/node_modules/exiftool-vendored.pl

Is there a reason you didn't add the other commands here?
