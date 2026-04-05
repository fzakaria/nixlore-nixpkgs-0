From: "langsjo" <langsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] raysession: 0.14.4 -> 0.18.0
Date: Sun, 05 Apr 2026 19:13:54 +0000
Message-ID: <500079.rc3037242475@nixpkgs.nixlore.dev>
In-Reply-To: <500079.patch.ab0a9d6619be@nixpkgs.nixlore.dev>
References: <500079@nixpkgs.nixlore.dev> <500079.patch.ab0a9d6619be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500079#discussion_r3037242475
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raysession/package.nix b/pkgs/by-name/ra/raysession/package.nix
> @@ -64,7 +84,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      homepage = "https://github.com/Houston4444/RaySession";
>      description = "Session manager for Linux musical programs";
>      license = lib.licenses.gpl2;
> -    maintainers = [ ];
> +    maintainers = with lib.maintainers; [ vojtechstep ];
>      platforms = lib.platforms.linux;

```suggestion
    platforms = lib.platforms.linux;
    mainProgram = "raysession";
```
consider also adding a mainprogram
