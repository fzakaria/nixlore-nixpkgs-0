From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/team: Prefix PR branch with create-pull-request
Date: Tue, 28 Oct 2025 09:22:45 +0000
Message-ID: <456335.rc2468672677@nixpkgs.nixlore.dev>
In-Reply-To: <456335@nixpkgs.nixlore.dev>
References: <456335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456335#discussion_r2468672677
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/team.yml b/.github/workflows/team.yml
> @@ -72,7 +72,7 @@ jobs:
>            author: ${{ steps.user.outputs.git-string }}
>            committer: ${{ steps.user.outputs.git-string }}
>            commit-message: "maintainers/github-teams.json: Automated sync"
> -          branch: github-team-sync
> +          branch: create-pull-request/github-team-sync

I implemented it as this:

```suggestion
          branch: pr/github-team-sync
```
