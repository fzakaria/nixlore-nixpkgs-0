From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Sat, 11 Oct 2025 09:45:52 +0000
Message-ID: <450864.rc2422692051@nixpkgs.nixlore.dev>
In-Reply-To: <450864.patch.c0c66842579a@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.patch.c0c66842579a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2422692051
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/team.yml b/.github/workflows/team.yml
> @@ -0,0 +1,70 @@
> [...]
> +          commit-message: "maintainers/github-teams.json: Automated sync"
> +          branch: github-team-sync
> +          title: Automated GitHub team sync
> +          body: |
> +            This is an automated PR to sync the GitHub teams with access to this repository to the `lib.teams` list.
> +
> +            This PR can be merged without taking any further action.
> +

Maybe we can enable auto-merge for these PRs, too. Doesn't need to be done in the initial PR, though. I am working on migrating the merge-bot to GHA - which will also enable these kinds of use-cases.
