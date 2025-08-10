From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 9menu: unstable-2021-02-24 -> 1.11, add update script
Date: Sun, 10 Aug 2025 16:01:18 +0000
Message-ID: <432501.rc2265343345@nixpkgs.nixlore.dev>
In-Reply-To: <432501.patch.c4cbd6cf79ae@nixpkgs.nixlore.dev>
References: <432501@nixpkgs.nixlore.dev> <432501.patch.c4cbd6cf79ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432501#discussion_r2265343345
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_9/_9menu/package.nix b/pkgs/by-name/_9/_9menu/package.nix
> @@ -2,22 +2,23 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "arnoldrobbins";
>      repo = "9menu";
> -    rev = "00cbf99c48dc580ca28f81ed66c89a98b7a182c8";
> -    sha256 = "arca8Gbr4ytiCk43cifmNj7SUrDgn1XB26zAhZrVDs0=";
> +    tag = "9menu-release-${finalAttrs.version}";
> +    sha256 = "sha256-J0vHArLH8WDCOvbbF4TYd9b75+5UkhnVdhbbeiUJ4SM=";

```suggestion
    hash = "sha256-J0vHArLH8WDCOvbbF4TYd9b75+5UkhnVdhbbeiUJ4SM=";
```
