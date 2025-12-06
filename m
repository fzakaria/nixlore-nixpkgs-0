From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xyce: 7.9 -> 7.10
Date: Sat, 06 Dec 2025 17:49:01 +0000
Message-ID: <468110.rc2595199243@nixpkgs.nixlore.dev>
In-Reply-To: <468110.patch.12140ab330d1@nixpkgs.nixlore.dev>
References: <468110@nixpkgs.nixlore.dev> <468110.patch.12140ab330d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468110#discussion_r2595199243
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xy/xyce/package.nix b/pkgs/by-name/xy/xyce/package.nix
> @@ -31,21 +30,23 @@
> [...]
>      rev = "Release-${version}";
> -    sha256 = "sha256-m8tHQYBs0hjepTDswrDJFRCPY941Ew98gYRPuQMdKZA=";
> +    sha256 = "sha256-8cvglBCykZVQk3BD7VE3riXfJ0PAEBwsoloqUsrMlBc=";
> +    name = "Xyce";
>    };
>  
>    regression_src = fetchFromGitHub {
>      owner = "Xyce";

```suggestion
    name = "Xyce_Regression";
    owner = "Xyce";
```
