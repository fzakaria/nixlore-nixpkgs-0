From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Sat, 11 Oct 2025 12:30:07 +0000
Message-ID: <450864.rc2422778343@nixpkgs.nixlore.dev>
In-Reply-To: <450864.rc2422689287@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.rc2422689287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2422778343
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/github-teams.json b/maintainers/github-teams.json
> @@ -0,0 +1,6508 @@
> [...]
> +      "arianvp": 628387,
> +      "flokli": 183879
> +    },
> +    "name": "systemd",
> +    "parent": "nixpkgs-maintainers",
> +    "permission": "pull"
> +  },
> +  "voters-2025": {

I'll consider it, though then this becomes more complicated and less generic, because the current script takes just the repo as an argument and works for all of them.
