From: "infinisil-test-user" <infinisil-test-user@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Mon, 27 Oct 2025 18:37:39 +0000
Message-ID: <450864.rc2466690769@nixpkgs.nixlore.dev>
In-Reply-To: <450864.rc2466629364@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.rc2466629364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2466690769
X-GitHub-Login: infinisil-test-user
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/team.yml b/.github/workflows/team.yml
> @@ -0,0 +1,80 @@
> [...]
> +          permission-administration: read
> +          permission-members: read
> +      - name: Fetch source
> +        uses: actions/checkout@08c6903cd8c0fde910a37f88322edcfb5dd907a8 # v5.0.0
> +        with:
> +          sparse-checkout: |
> +            ci/github-script
> +            maintainers/github-teams.json

Yup indeed that was it, thanks!
