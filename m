From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anytype: fix desktop entry wrapper
Date: Fri, 01 May 2026 13:18:40 +0000
Message-ID: <514596.rc3173297865@nixpkgs.nixlore.dev>
In-Reply-To: <514596.patch.fd66ed2aa991@nixpkgs.nixlore.dev>
References: <514596@nixpkgs.nixlore.dev> <514596.patch.fd66ed2aa991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514596#discussion_r3173297865
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -29842,6 +29792,12 @@
> [...]
>      name = "Xavier Lambein";
>    };
> +  xmnlz = {
> +    name = "xmnlz";
> +    github = "xmnlz";
> +    githubId = 63904972;
> +    email = "lemmeq9+nixos@gmail.com";
> +  };

You have added yourself into the maintainer info list, but not as anytype maintainer. Did you mean to do that as well?
