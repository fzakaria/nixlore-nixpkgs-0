From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgit2: add linking exception
Date: Mon, 24 Aug 2026 03:49:59 +0000
Message-ID: <555691.rc3840579208@nixpkgs.nixlore.dev>
In-Reply-To: <555691.patch.23eea6b3c8c7@nixpkgs.nixlore.dev>
References: <555691@nixpkgs.nixlore.dev> <555691.patch.23eea6b3c8c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555691#discussion_r3840579208
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libgit2/package.nix b/pkgs/by-name/li/libgit2/package.nix
> @@ -109,7 +109,7 @@ stdenv.mkDerivation (finalAttrs: {
>      description = "Linkable library implementation of Git that you can use in your application";
>      mainProgram = "git2";
>      homepage = "https://libgit2.org/";
> -    license = lib.licenses.gpl2Only;
> +    license = with lib.licenses; WITH gpl2Only gccException20;
>      platforms = lib.platforms.all;
>      maintainers = with lib.maintainers; [ SuperSandro2000 ];

```suggestion
    maintainers = [ ];
```
