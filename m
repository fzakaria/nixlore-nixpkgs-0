From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/test: run when more files are changed
Date: Fri, 06 Mar 2026 02:21:18 +0000
Message-ID: <495619.rc2893442254@nixpkgs.nixlore.dev>
In-Reply-To: <495619.rc2890792718@nixpkgs.nixlore.dev>
References: <495619@nixpkgs.nixlore.dev> <495619.rc2890792718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495619#discussion_r2893442254
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/test.yml b/.github/workflows/test.yml
> @@ -55,10 +55,15 @@ jobs:
> [...]
> +              '.github/workflows/check.yml',
>                '.github/workflows/eval.yml',
>                '.github/workflows/lint.yml',
>                '.github/workflows/merge-group.yml',
>                '.github/workflows/test.yml',
> +              'ci/github-script/supportedSystems.js',
> +              'ci/supportedBranches.js',
> +              'pkgs/top-level/release-supported-systems.json',

Correct, removed.
