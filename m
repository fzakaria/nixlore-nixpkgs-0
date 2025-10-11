From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Sat, 11 Oct 2025 09:40:13 +0000
Message-ID: <450864.rc2422688936@nixpkgs.nixlore.dev>
In-Reply-To: <450864.patch.6d89dcd57701@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.patch.6d89dcd57701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2422688936
X-GitHub-Login: wolfgangwalther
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

I think we should exclude the maintainer team itself - this just blows up the file massively.

(although I'm not sure whether it might be useful for the maintainer part of my idea to replace rfc39)
