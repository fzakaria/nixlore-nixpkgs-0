From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] geneweb: init 7.1.0-beta2
Date: Fri, 22 May 2026 13:03:05 +0000
Message-ID: <522751.rc3288533389@nixpkgs.nixlore.dev>
In-Reply-To: <522751.patch.5d4bf770422b@nixpkgs.nixlore.dev>
References: <522751@nixpkgs.nixlore.dev> <522751.patch.5d4bf770422b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522751#discussion_r3288533389
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6142,6 +6142,12 @@
> [...]
>      name = "Alex Clarke";
>    };
> +  darkone = {
> +    email = "darkone@darkone.yt";
> +    github = "darkone-linux";
> +    githubId = 162493435;
> +    name = "Guillaume Ponçon";
> +  };

This should be its own commit: `maintainers: add darkone`. Ideally also be the first commit.
