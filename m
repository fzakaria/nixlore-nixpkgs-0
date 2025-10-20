From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Mon, 20 Oct 2025 16:36:45 +0000
Message-ID: <450864.rc2445547656@nixpkgs.nixlore.dev>
In-Reply-To: <450864.rc2422688936@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.rc2422688936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2445547656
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

I now changed it so that the nixpkgs-maintainers, nixpkgs-committers and voters* teams won't be synced. We can still remove this restriction for nixpkgs-maintainers later if necessary.
