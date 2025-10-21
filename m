From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Tue, 21 Oct 2025 20:57:58 +0000
Message-ID: <450864.rc2449683916@nixpkgs.nixlore.dev>
In-Reply-To: <450864.rc2449231496@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.rc2449231496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2449683916
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/team.yml b/.github/workflows/team.yml
> @@ -0,0 +1,77 @@
> [...]
> +      - name: Create Pull Request
> +        uses: peter-evans/create-pull-request@271a8d0340265f705b14b6d32b9829c1cb33d45e # v7.0.8
> +        with:
> +          token: ${{ steps.sync-token.outputs.token }}
> +          add-paths: maintainers/github-teams.json
> +          author: ${{ steps.user.outputs.git-string }}
> +          committer: ${{ steps.user.outputs.git-string }}
> +          commit-message: "maintainers/github-teams.json: Automated sync"

There's no policy for that and I don't think there should be one, see also https://github.com/NixOS/nixpkgs/issues/281573.

Btw sorry to be annoying again, but this (and really also https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2449175385) is something that shouldn't be reviewed for, in line with our [policy against style-based reviews](https://github.com/NixOS/nixpkgs/blob/fe584505f5ca13f40ff73f6617b3c1349b2d10eb/CONTRIBUTING.md?plain=1#L686-L690).

I know you mean well, but we all need to take that policy seriously, it was established for a reason: https://github.com/NixOS/nixpkgs/issues/387072
