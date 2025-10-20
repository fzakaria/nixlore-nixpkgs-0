From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Mon, 20 Oct 2025 16:38:09 +0000
Message-ID: <450864.rc2445550379@nixpkgs.nixlore.dev>
In-Reply-To: <450864.rc2422692051@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.rc2422692051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2445550379
X-GitHub-Login: infinisil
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

Yeah this can be done later, for now I added myself as code owner so I can merge them manually.
