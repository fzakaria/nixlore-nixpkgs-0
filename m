From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kloak: init at 0.5.6-1 + module init
Date: Wed, 29 Oct 2025 16:13:13 +0000
Message-ID: <456709.rc2474107015@nixpkgs.nixlore.dev>
In-Reply-To: <456709.patch.d6a6b4a82cf4@nixpkgs.nixlore.dev>
References: <456709@nixpkgs.nixlore.dev> <456709.patch.d6a6b4a82cf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456709#discussion_r2474107015
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -10367,6 +10367,12 @@
> [...]
>      name = "hhydraa";
>    };
> +  hydrafog = {
> +    email = "surfinwave@proton.me";
> +    github = "hydrafog";
> +    githubId = 240524466;
> +    name = "hydrafog";
> +  };

you're off by 300 lines. see the failing CI's logs on how to quickly format this (except do not use `nix fmt`, cuz it'll copy all 5 GB of your Nixpkgs into the store, which is gonna be hella slow and IO-overloading)
