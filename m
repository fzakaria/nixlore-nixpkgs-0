From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prettier: use pnpm_10
Date: Mon, 08 Jun 2026 06:18:43 +0000
Message-ID: <529344.rc3371155501@nixpkgs.nixlore.dev>
In-Reply-To: <529344.patch.94b4fde482a4@nixpkgs.nixlore.dev>
References: <529344@nixpkgs.nixlore.dev> <529344.patch.94b4fde482a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529344#discussion_r3371155501
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prettier/package.nix b/pkgs/by-name/pr/prettier/package.nix
> @@ -102,7 +102,7 @@ let
>          patches
>          ;
>  
> -      pnpm = pnpm_9;
> +      pnpm = pnpm_10;
>        fetcherVersion = 3;
>        hash = "sha256-WPsVL05rVku2YSbfjHX4/BoFM+qvIm4sZip7pISg0vA=";

```suggestion
      hash = "sha256-S9d89o5GNUGLoc9SBe58qKmbPEdGj3PEnQN+eADG4SU=";
```
