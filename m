From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ci/github-script/prepare: move more steps from workflow
Date: Wed, 20 Aug 2025 15:55:22 +0000
Message-ID: <435302.rc2288609197@nixpkgs.nixlore.dev>
In-Reply-To: <435302.rc2288593481@nixpkgs.nixlore.dev>
References: <435302@nixpkgs.nixlore.dev> <435302.rc2288593481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435302#discussion_r2288609197
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/prepare.js b/ci/github-script/prepare.js
> @@ -1,3 +1,5 @@
> +const { classify } = require('../supportedBranches.js')

You can see the `pull_request` triggered workflow of this PR: https://github.com/NixOS/nixpkgs/actions/runs/17102871984/job/48503952884?pr=435302

No import failures.
