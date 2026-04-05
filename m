From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-mixer: init at 3.2.0
Date: Sun, 05 Apr 2026 07:52:10 +0000
Message-ID: <506231.rc3036553009@nixpkgs.nixlore.dev>
In-Reply-To: <506231.rc3035959525@nixpkgs.nixlore.dev>
References: <506231@nixpkgs.nixlore.dev> <506231.rc3035959525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506231#discussion_r3036553009
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -13394,6 +13394,12 @@
> [...]
>      matrix = "@j.r:chaos.jetzt";
>    };
> +  jujb233 = {
> +    name = "jujb233";
> +    email = "j3207068746@163.com";
> +    github = "jujb233";
> +    githubId = 191588056;
> +  };

This was not addressed. Please squash all the fixup commits into the one initing the package so there are only two `maintainers: add jujb233` and `commits: sdl3-mixer: init at 3.2.0`, in that order. You'll have to use `git rebase` and force push to do that.
