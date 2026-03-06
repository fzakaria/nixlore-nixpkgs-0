From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/github-script/lint-commits: error when conventional commit format is used
Date: Fri, 06 Mar 2026 22:42:18 +0000
Message-ID: <495531.rc2898214355@nixpkgs.nixlore.dev>
In-Reply-To: <495531.rc2893515211@nixpkgs.nixlore.dev>
References: <495531@nixpkgs.nixlore.dev> <495531.rc2893515211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495531#discussion_r2898214355
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/lint-commits.js b/ci/github-script/lint-commits.js
> @@ -67,68 +46,33 @@ async function checkCommitMessages({ github, context, core, repoPath }) {
> [...]
> +  const conventionalCommitTypes = [
> +    'build',
> +    'chore',
> +    'docs',
> +    'feat',
> +    'feature',
> +    'fix',
> +    'perf',

Alright, that wasn't bad at all. Should be good now.
