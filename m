From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Tue, 21 Oct 2025 20:52:28 +0000
Message-ID: <450864.rc2449671945@nixpkgs.nixlore.dev>
In-Reply-To: <450864.rc2449180438@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.rc2449180438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2449671945
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/team-sync.yml b/.github/workflows/team-sync.yml
> @@ -0,0 +1,77 @@
> [...]
> +        with:
> +          token: ${{ steps.sync-token.outputs.token }}
> +          add-paths: maintainers/github-teams.json
> +          author: ${{ steps.user.outputs.git-string }}
> +          committer: ${{ steps.user.outputs.git-string }}
> +          commit-message: "maintainers/github-teams.json: Automated sync"
> +          branch: github-team-sync
> +          title: Automated GitHub team sync

We can barely count https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md?plain=1#L207 as the written down convention for this and I also agree with it, but otherwise I'd complain about this review comment ;)
