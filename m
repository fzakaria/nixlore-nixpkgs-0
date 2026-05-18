From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zztgo: init at 0-unstable-2020-05-29
Date: Mon, 18 May 2026 18:20:28 +0000
Message-ID: <520737.rc3261098780@nixpkgs.nixlore.dev>
In-Reply-To: <520737.patch.e0a1ee72af27@nixpkgs.nixlore.dev>
References: <520737@nixpkgs.nixlore.dev> <520737.patch.e0a1ee72af27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520737#discussion_r3261098780
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4542,6 +4542,12 @@
> [...]
>      name = "Casey Avila";
>    };
> +  castorNova2 = {
> +    email = "solemnsquire@gmail.com";
> +    github = "castorNova2";
> +    githubId = 84083897;
> +    name = "Nidhish Chauhan";
> +  };

This should be added in a dedicated commit, _before_ the commit that adds the package using it.

```
maintainers: add castorNova2
```

You can also rebase your other PRs that use your maintainers entry onto that commit.
