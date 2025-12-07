From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xyce: 7.9 -> 7.10
Date: Sun, 07 Dec 2025 07:21:46 +0000
Message-ID: <468110.rc2596130976@nixpkgs.nixlore.dev>
In-Reply-To: <468110.rc2595199243@nixpkgs.nixlore.dev>
References: <468110@nixpkgs.nixlore.dev> <468110.rc2595199243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468110#discussion_r2596130976
X-GitHub-Login: fedeinthemix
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

I'll push with the change.
