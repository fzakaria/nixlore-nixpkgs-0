From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/github-script/lint-commits: error when conventional commit format is used
Date: Sat, 07 Mar 2026 01:02:17 +0000
Message-ID: <495531.rc2898577987@nixpkgs.nixlore.dev>
In-Reply-To: <495531.rc2898419662@nixpkgs.nixlore.dev>
References: <495531@nixpkgs.nixlore.dev> <495531.rc2898419662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495531#discussion_r2898577987
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/get-pr-commit-details.js b/ci/github-script/get-pr-commit-details.js
> @@ -0,0 +1,111 @@
> [...]
> +          \d+\t\d+\t[file path]
> +          [repeat]
> +          [blank line]
> +          ```
> +        */
> +      const result = (
> +        await runGit({
> +          args: ['log', '--format=%s', '--numstat', '-1', sha],


> We need the subject, though.

Oops. That's what I get for doing an initial review from my phone!
