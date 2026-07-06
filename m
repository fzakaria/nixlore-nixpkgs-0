From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freqle: init at 0.1.0
Date: Mon, 06 Jul 2026 03:22:35 +0000
Message-ID: <538294.rc3526260905@nixpkgs.nixlore.dev>
In-Reply-To: <538294.patch.b276999b1f43@nixpkgs.nixlore.dev>
References: <538294@nixpkgs.nixlore.dev> <538294.patch.b276999b1f43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538294#discussion_r3526260905
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -13436,6 +13436,12 @@
> [...]
>      matrix = "@matrix:03j.de";
>    };
> +  jonascarpay = {
> +    name = "Jonas Carpay";
> +    email = "jonascarpay@gmail.com";
> +    github = "jonascarpay";
> +    githubId = 3593851;
> +  };

I think the standard suggestion is to add this to a separate commit, so that it doesn't accidentally get removed in the unlikely event that `pkgs/by-name/fr/freqle/package.nix` is reverted.
