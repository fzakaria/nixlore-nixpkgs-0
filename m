From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deterministic-uname: set pname and version
Date: Thu, 23 Jul 2026 14:06:21 +0000
Message-ID: <544494.rc3638736574@nixpkgs.nixlore.dev>
In-Reply-To: <544494.patch.cc65da66f81f@nixpkgs.nixlore.dev>
References: <544494@nixpkgs.nixlore.dev> <544494.patch.cc65da66f81f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544494#discussion_r3638736574
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deterministic-uname/package.nix b/pkgs/by-name/de/deterministic-uname/package.nix
> @@ -10,7 +10,8 @@
>  }:
>  
>  replaceVarsWith {
> -  name = "uname";
> +  pname = "uname";
> +  version = lib.trivial.release;

see https://github.com/NixOS/nixpkgs/pull/541953/files#r3638733920
