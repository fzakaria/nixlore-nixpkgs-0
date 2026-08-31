From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/github-script: convert to ES modules
Date: Mon, 31 Aug 2026 20:05:00 +0000
Message-ID: <558135.rc3897935987@nixpkgs.nixlore.dev>
In-Reply-To: <558135.patch.eb501c45ae84@nixpkgs.nixlore.dev>
References: <558135@nixpkgs.nixlore.dev> <558135.patch.eb501c45ae84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558135#discussion_r3897935987
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/test.yml b/.github/workflows/test.yml
> @@ -61,9 +62,11 @@ jobs:
> [...]
>                '.github/workflows/merge-group.yml',
>                '.github/workflows/test.yml',
> +              'ci/github-script/package.json',
> +              'ci/github-script/package-lock.json',
> +              'ci/github-script/supportedBranches.js',
>                'ci/github-script/supportedSystems.js',
>                'ci/pinned.json',
> -              'ci/supportedBranches.js',

Good cleanup, but I see this as a separate change (separate commit)
