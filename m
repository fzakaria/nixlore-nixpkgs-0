From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.plumbum: 1.10.0 -> 2.0.1
Date: Thu, 23 Jul 2026 12:45:50 +0000
Message-ID: <543807.rc3638165812@nixpkgs.nixlore.dev>
In-Reply-To: <543807.patch.c99419b3ff82@nixpkgs.nixlore.dev>
References: <543807@nixpkgs.nixlore.dev> <543807.patch.c99419b3ff82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543807#discussion_r3638165812
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plumbum/default.nix b/pkgs/development/python-modules/plumbum/default.nix
> @@ -6,35 +6,42 @@
> [...]
>    };
>  
>    build-system = [
>      hatchling
>      hatch-vcs
>    ];
>  
> +  propagatedBuildInputs = [

```suggestion
  dependencies = [
```
