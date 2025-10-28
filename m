From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Tue, 28 Oct 2025 00:23:30 +0000
Message-ID: <450864.rc2467512235@nixpkgs.nixlore.dev>
In-Reply-To: <450864.rc2467509174@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.rc2467509174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2467512235
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/team.yml b/.github/workflows/team.yml
> @@ -0,0 +1,81 @@
> [...]
> +        uses: peter-evans/create-pull-request@271a8d0340265f705b14b6d32b9829c1cb33d45e # v7.0.8
> +        with:
> +          token: ${{ steps.sync-token.outputs.token }}
> +          add-paths: maintainers/github-teams.json
> +          author: ${{ steps.user.outputs.git-string }}
> +          committer: ${{ steps.user.outputs.git-string }}
> +          commit-message: "maintainers/github-teams.json: Automated sync"
> +          branch: github-team-sync

Now opened https://github.com/NixOS/nixpkgs/pull/456335 and https://github.com/NixOS/org/pull/186 to fix this
