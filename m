From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Sat, 11 Oct 2025 18:50:01 +0000
Message-ID: <450864.rc2423086484@nixpkgs.nixlore.dev>
In-Reply-To: <450864.rc2422689287@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.rc2422689287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2423086484
X-GitHub-Login: wolfgangwalther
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

There's a second cross-check that we might want to do: Check that all subteams of the `nixpkgs-maintainers` team are actually in `team-list.nix`. Because if they're not, then the visibility for non-org members is very hard / zero - the team won't be available in `lib.teams`.
