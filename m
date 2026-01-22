From: "jasonodoom" <jasonodoom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raylib: 5.5 -> 5.5-unstable-2026-01-20
Date: Thu, 22 Jan 2026 06:26:57 +0000
Message-ID: <482548.rc2715477754@nixpkgs.nixlore.dev>
In-Reply-To: <482548.rc2715433215@nixpkgs.nixlore.dev>
References: <482548@nixpkgs.nixlore.dev> <482548.rc2715433215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482548#discussion_r2715477754
X-GitHub-Login: jasonodoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raylib/package.nix b/pkgs/by-name/ra/raylib/package.nix
> @@ -36,13 +36,13 @@ lib.checkListOfEnum "raylib: platform"
> [...]
> +      version = "5.5-unstable-2026-01-20";
>  
>        src = fetchFromGitHub {
>          owner = "raysan5";
>          repo = "raylib";
> -        rev = finalAttrs.version;
> -        hash = "sha256-J99i4z4JF7d6mJNuJIB0rHNDhXJ5AEkG0eBvvuBLHrY=";
> +        rev = "c610d228a244f930ad53492604640f39584c66da";

@eljamm done
