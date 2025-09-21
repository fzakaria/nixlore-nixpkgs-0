From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: new workflow for kernel changes
Date: Sun, 21 Sep 2025 15:22:54 +0000
Message-ID: <444973.rc2366275401@nixpkgs.nixlore.dev>
In-Reply-To: <444973.patch.9f95c2ace2ba@nixpkgs.nixlore.dev>
References: <444973@nixpkgs.nixlore.dev> <444973.patch.9f95c2ace2ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444973#discussion_r2366275401
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -495,6 +495,31 @@ In order to help the decision, CI automatically assigns [`rebuild` labels](https
> [...]
> +
> +* The label `10.rebuild-all-nixos-tests` is set, or
> +* The PR is a change affecting the Linux kernel.
> +
> +The branch gets merged weekly along with Linux kernel updates which directly go to `master` and also cause a rebuild of all tests.
> +
> +__Critical__ security updates that are qualified for `batch-with-kernel-updates` should be merged into this branch.
> +After that, the entire branch should be merged into `master`.

The first sentence reads a bit like a no-op: Well, yes, if they are qualified, they should go into that branch, what's the point?

I *think* you're trying to make is more like "with a critical security update on that branch, you can accelerate the merge into master and don't need to wait for a week", right?

Not entirely clear, yet.
