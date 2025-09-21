From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: new workflow for kernel changes
Date: Sun, 21 Sep 2025 15:51:46 +0000
Message-ID: <444973.rc2366286511@nixpkgs.nixlore.dev>
In-Reply-To: <444973.patch.9f95c2ace2ba@nixpkgs.nixlore.dev>
References: <444973@nixpkgs.nixlore.dev> <444973.patch.9f95c2ace2ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444973#discussion_r2366286511
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -495,6 +495,31 @@ In order to help the decision, CI automatically assigns [`rebuild` labels](https
> [...]
> +* The label `10.rebuild-all-nixos-tests` is set, or
> +* The PR is a change affecting the Linux kernel.
> +
> +The branch gets merged weekly along with Linux kernel updates which directly go to `master` and also cause a rebuild of all tests.
> +
> +__Critical__ security updates that are qualified for `batch-with-kernel-updates` should be merged into this branch.
> +After that, the entire branch should be merged into `master`.
> +In exceptional cases where a lot of changes stacked up in `batch-with-kernel-updates` and a high-risk security release, the update can be directly shipped to `master`, short-circuiting the `batch-with-kernel-updates` branch.

I don't really understand this part. Why would we ever short-circuit batch-with-kernel-updates?
