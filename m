From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Wed, 22 Oct 2025 17:32:29 +0000
Message-ID: <450864.rc2452824227@nixpkgs.nixlore.dev>
In-Reply-To: <450864.patch.c0c66842579a@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.patch.c0c66842579a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2452824227
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/team.yml b/.github/workflows/team.yml
> @@ -0,0 +1,76 @@
> +name: Teams

Since we changed the name of the workflow, let me add a suggestion to change the *filename* accordingly to `teams.yml`. I wouldn't comment on it, if a later change wouldn't cause this to be a separate "workflow" in the Github Actions UI, which would result in two entries in https://github.com/NixOS/nixpkgs/actions with the same user-facing name. For that reason a later change is undesirable.
