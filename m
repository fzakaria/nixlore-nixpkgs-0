From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim: deprecate and move os and cpu to stdenv.targetPlatform.nim
Date: Wed, 06 May 2026 12:29:29 +0000
Message-ID: <513302.rc3195397312@nixpkgs.nixlore.dev>
In-Reply-To: <513302.rc3182322637@nixpkgs.nixlore.dev>
References: <513302@nixpkgs.nixlore.dev> <513302.rc3182322637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513302#discussion_r3195397312
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nim-unwrapped-2_2/package.nix b/pkgs/by-name/ni/nim-unwrapped-2_2/package.nix
> @@ -167,10 +96,6 @@ stdenv.mkDerivation (finalAttrs: {
>      runHook postInstall
>    '';
>  
> -  passthru = {
> -    inherit nimHost nimTarget;
> -  };

Huh weird it works.
