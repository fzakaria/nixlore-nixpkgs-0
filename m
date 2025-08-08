From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/byedpi: init
Date: Fri, 08 Aug 2025 12:38:48 +0000
Message-ID: <431963.rc2262865808@nixpkgs.nixlore.dev>
In-Reply-To: <431963.r3100667039@nixpkgs.nixlore.dev>
References: <431963@nixpkgs.nixlore.dev> <431963.r3100667039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431963#discussion_r2262865808
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -27392,6 +27392,12 @@
> [...]
>      name = "Woze Parrot";
>    };
> +  wozrer = {
> +    name = "wozrer";
> +    email = "wozrer@proton.me";
> +    github = "wrrrzr";
> +    githubId = 161970349;
> +  };

And maintainer addition should be a separate commit (within this PR, don't open a new one), that precedes the new module(s) or package(s)

Hint

and titled `maintainers: add wozrer`
