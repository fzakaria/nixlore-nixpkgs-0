From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/github-script/lint-commits: error when conventional commit format is used
Date: Thu, 12 Mar 2026 07:22:04 +0000
Message-ID: <495531.rc2922767152@nixpkgs.nixlore.dev>
In-Reply-To: <495531.patch.743ab29528fd@nixpkgs.nixlore.dev>
References: <495531@nixpkgs.nixlore.dev> <495531.patch.743ab29528fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495531#discussion_r2922767152
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/test.yml b/.github/workflows/test.yml
> @@ -77,6 +77,7 @@ jobs:
>                'ci/github-script/bot.js',
>                'ci/github-script/check-target-branch.js',
>                'ci/github-script/commits.js',
> +              'ci/github-script/get-pr-commit-messages.js',

```suggestion
              'ci/github-script/get-pr-commit-details.js',
```
