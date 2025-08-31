From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vital: add desktop entry, set license to unfree
Date: Sun, 31 Aug 2025 21:10:22 +0000
Message-ID: <433015.rc2312628918@nixpkgs.nixlore.dev>
In-Reply-To: <433015.patch.e3ee153e74cc@nixpkgs.nixlore.dev>
References: <433015@nixpkgs.nixlore.dev> <433015.patch.e3ee153e74cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433015#discussion_r2312628918
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -14673,6 +14673,12 @@
> [...]
>      name = "Lorenz Leutgeb";
>    };
> +  lortane = {
> +    email = "lortane@pm.me";
> +    github = "lortane";
> +    githubId = 61233304;
> +    name = "Lorenzo Ortiz";
> +  };

please split of this change to a separate commit titled `maintainers: add lortane` preceeding the rest of the changes
