From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xyce: 7.9 -> 7.10
Date: Sun, 07 Dec 2025 07:21:26 +0000
Message-ID: <468110.rc2596130869@nixpkgs.nixlore.dev>
In-Reply-To: <468110.rc2595199158@nixpkgs.nixlore.dev>
References: <468110@nixpkgs.nixlore.dev> <468110.rc2595199158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468110#discussion_r2596130869
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xy/xyce/package.nix b/pkgs/by-name/xy/xyce/package.nix
> @@ -31,21 +30,23 @@
> [...]
>  
>  let
> -  version = "7.9.0";
> +  version = "7.10.0";
>  
>    # using fetchurl or fetchFromGitHub doesn't include the manuals
>    # due to .gitattributes files
>    xyce_src = fetchgit {

I'll push with the change.
