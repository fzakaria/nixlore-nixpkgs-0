From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codechecker: 6.28.0 -> 6.29.1
Date: Sat, 19 Sep 2026 23:07:18 +0000
Message-ID: <564553.rc4055128450@nixpkgs.nixlore.dev>
In-Reply-To: <564553.patch.2442f0426226@nixpkgs.nixlore.dev>
References: <564553@nixpkgs.nixlore.dev> <564553.patch.2442f0426226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564553#discussion_r4055128450
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codechecker/package.nix b/pkgs/by-name/co/codechecker/package.nix
> @@ -16,39 +16,41 @@
> [...]
> +    hash = "sha256-0D8eO+UumjZXh/t00IUcBLtUUwXJINbFaUG+svkOScQ=";
>    };
>  
>    build-system = with python3Packages; [
>      setuptools
>    ];
>  
>    dependencies = with python3Packages; [

I don't see a reason to change the order of the dependencies. That just increases the diff, I guess.

Please restore the order and just add/remove packages.
