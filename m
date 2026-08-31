From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/github-script: convert to ES modules
Date: Mon, 31 Aug 2026 20:05:12 +0000
Message-ID: <558135.rc3897937369@nixpkgs.nixlore.dev>
In-Reply-To: <558135.patch.eb501c45ae84@nixpkgs.nixlore.dev>
References: <558135@nixpkgs.nixlore.dev> <558135.patch.eb501c45ae84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558135#discussion_r3897937369
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/test.yml b/.github/workflows/test.yml
> @@ -82,13 +85,15 @@ jobs:
> [...]
>                'ci/github-script/prepare.js',
>                'ci/github-script/reviewers.js',
>                'ci/github-script/reviews.js',
> +              'ci/github-script/supportedBranches.js',
>                'ci/github-script/supportedSystems.js',
>                'ci/github-script/withRateLimit.js',
>                'ci/pinned.json',
> -              'ci/supportedBranches.js',

Same
