From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ast-metrics: init at 0.43.1
Date: Mon, 02 Nov 2026 18:55:29 +0000
Message-ID: <562000.rc4446457696@nixpkgs.nixlore.dev>
In-Reply-To: <562000.patch.667f9e80059b@nixpkgs.nixlore.dev>
References: <562000@nixpkgs.nixlore.dev> <562000.patch.667f9e80059b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562000#discussion_r4446457696
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5075,6 +5075,12 @@
> [...]
>      name = "Charlotte Harludo";
>    };
> +  charly = {
> +    matrix = "@charlycoste:matrix.org";
> +    github = "charlycoste";
> +    githubId = 352634;
> +    name = "Charles-Édouard Coste";
> +  };

This should be a separate commit preceding the package addition
