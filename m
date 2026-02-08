From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jchempaint: init at 3.4-SNAPSHOT-2025-10-15
Date: Sun, 08 Feb 2026 03:34:43 +0000
Message-ID: <454739.rc2778448214@nixpkgs.nixlore.dev>
In-Reply-To: <454739.patch.47715aa69c60@nixpkgs.nixlore.dev>
References: <454739@nixpkgs.nixlore.dev> <454739.patch.47715aa69c60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454739#discussion_r2778448214
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jc/jchempaint/package.nix b/pkgs/by-name/jc/jchempaint/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  lib,
> +  maven,
> +  fetchFromGitHub,
> +  makeWrapper,
> +  jre,
> +  jdk, # needed to suppress the following warnings during build:
> +  # [WARNING] msgfmt: Java compiler not found, try setting $JAVAC
> +  # [WARNING] msgfmt: compilation of Java class failed, please try --verbose or set $JAVAC

```suggestion
  jdk,
```
this means the java compiler is missing
