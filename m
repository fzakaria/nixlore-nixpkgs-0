From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qidi-studio-bin: init at 2.02.00.61
Date: Tue, 16 Sep 2025 16:30:52 +0000
Message-ID: <443439.rc2353057949@nixpkgs.nixlore.dev>
In-Reply-To: <443439.patch.522768e1d01e@nixpkgs.nixlore.dev>
References: <443439@nixpkgs.nixlore.dev> <443439.patch.522768e1d01e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443439#discussion_r2353057949
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -18361,6 +18361,13 @@
> [...]
>    };
> +  niklasthorild = {
> +    name = "Niklas Thorild";
> +    email = "niklas@thorild.se";
> +    github = "niklasthorild";
> +    githubId = 224864856;
> +    keys = [ { fingerprint = "D116 2896 7DD7 4341 DF3C  AB2D 285C 222F EC9C 0336"; } ];
> +  };

maintainer addition must be its own commit (within **this** PR! don't open a new one), that precedes the new content
