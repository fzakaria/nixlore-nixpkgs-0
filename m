From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makeself: 2.4.5 -> 2.5.0
Date: Tue, 16 Sep 2025 23:15:20 +0000
Message-ID: <438276.rc2353851029@nixpkgs.nixlore.dev>
In-Reply-To: <438276.patch.8f9cbdf54254@nixpkgs.nixlore.dev>
References: <438276@nixpkgs.nixlore.dev> <438276.patch.8f9cbdf54254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438276#discussion_r2353851029
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/makeself/package.nix b/pkgs/by-name/ma/makeself/package.nix
> @@ -9,15 +9,15 @@
>  }:
>  
>  stdenv.mkDerivation rec {
> -  version = "2.4.5";
> +  version = "2.5.0";
>    pname = "makeself";

```suggestion
  pname = "makeself";
  version = "2.5.0";
```
