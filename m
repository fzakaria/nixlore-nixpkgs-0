From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/github-script/lint-commits: error when conventional commit format is used
Date: Sat, 07 Mar 2026 11:58:24 +0000
Message-ID: <495531.rc2899581701@nixpkgs.nixlore.dev>
In-Reply-To: <495531.rc2898453951@nixpkgs.nixlore.dev>
References: <495531@nixpkgs.nixlore.dev> <495531.rc2898453951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495531#discussion_r2899581701
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/get-pr-commit-details.js b/ci/github-script/get-pr-commit-details.js
> @@ -0,0 +1,111 @@
> [...]
> +  return await execFile('git', args)
> +}
> +
> +/**
> + * Gets the SHA, subject and changed files for each commit in the given PR.
> + *
> + * Don't use GitHub API at all: the "list commits on PR" endpoint has a limit
> + * of 250 commits and doesn't return the changed files.

Thanks for the in depth analysis! I'm happy with your conclusion.

Let's keep this thread open in case others in @NixOS/nixpkgs-ci are interested or have opinions.
