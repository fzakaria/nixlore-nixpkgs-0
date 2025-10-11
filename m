From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Sat, 11 Oct 2025 12:28:39 +0000
Message-ID: <450864.rc2422777341@nixpkgs.nixlore.dev>
In-Reply-To: <450864.rc2422688936@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.rc2422688936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2422777341
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/github-teams.json b/maintainers/github-teams.json
> @@ -0,0 +1,6508 @@
> [...]
> +      "emilazy": 18535642,
> +      "wolfgangwalther": 9132420
> +    },
> +    "name": "Nixpkgs core",
> +    "parent": null,
> +    "permission": "admin"
> +  },
> +  "nixpkgs-maintainers": {

Yeah I think it makes sense to leave this in because I suspect we can do a lot for RFC39 with it. Also I like the simplicity of just generating all teams that have access to the repo, otherwise we'd need to maintain some listing of teams that shouldn't be synced.
