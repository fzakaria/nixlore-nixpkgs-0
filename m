From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] verifpal: 0.31.2 -> 0.52.0
Date: Thu, 21 May 2026 20:17:34 +0000
Message-ID: <513283.rc3284067135@nixpkgs.nixlore.dev>
In-Reply-To: <513283.patch.dd4a69ea5338@nixpkgs.nixlore.dev>
References: <513283@nixpkgs.nixlore.dev> <513283.patch.dd4a69ea5338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513283#discussion_r3284067135
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/verifpal/package.nix b/pkgs/by-name/ve/verifpal/package.nix
> @@ -1,24 +1,21 @@
> [...]
>    pname = "verifpal";
> -  version = "0.31.2";
> +  version = "0.51.0";
>  
>    src = fetchFromGitHub {
>      owner = "symbolicsoft";
>      repo = "verifpal";
>      rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
