From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] recyclarr: 7.4.1 -> 8.5.1
Date: Sun, 05 Apr 2026 16:33:18 +0000
Message-ID: <493140.rc3037068464@nixpkgs.nixlore.dev>
In-Reply-To: <493140.patch.a4ade3df44b8@nixpkgs.nixlore.dev>
References: <493140@nixpkgs.nixlore.dev> <493140.patch.a4ade3df44b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493140#discussion_r3037068464
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/recyclarr/package.nix b/pkgs/by-name/re/recyclarr/package.nix
> @@ -9,39 +9,41 @@
> [...]
> +    hash = "sha256-q2WEa28TYmmg2KDTIsT7AHQC5o0YwpOw+zmepvhoLaI=";
>    };
>  
> -  projectFile = "Recyclarr.sln";
> +  projectFile = "Recyclarr.slnx";
>    nugetDeps = ./deps.json;
>  
>    prePatch = ''

```suggestion
  postPatch = ''
```
