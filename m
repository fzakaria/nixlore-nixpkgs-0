From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixoscope: 0-unstable-2026-03-05 -> 0.1.0
Date: Sat, 14 Mar 2026 14:55:05 +0000
Message-ID: <499815.rc2935375878@nixpkgs.nixlore.dev>
In-Reply-To: <499815.patch.1ac0a6bf3aa9@nixpkgs.nixlore.dev>
References: <499815@nixpkgs.nixlore.dev> <499815.patch.1ac0a6bf3aa9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499815#discussion_r2935375878
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixoscope/package.nix b/pkgs/by-name/ni/nixoscope/package.nix
> @@ -1,18 +1,21 @@
> [...]
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "giomf";
> -    repo = "nixoscope";
> -    rev = "71de2ff0b4c9376db759a05ad58ace87d2b52ccb";
> -    hash = "sha256-5yNGtEWlSAfJcy4X8C3dHQ+4Xaawi6aX20C82bfZxG4=";
> +    repo = pname;

```suggestion
    repo = "nixoscope";
```
That is an anti pattern
