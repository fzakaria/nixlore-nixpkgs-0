From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: new workflow for kernel changes
Date: Sun, 21 Sep 2025 15:53:25 +0000
Message-ID: <444973.rc2366287022@nixpkgs.nixlore.dev>
In-Reply-To: <444973.patch.9f95c2ace2ba@nixpkgs.nixlore.dev>
References: <444973@nixpkgs.nixlore.dev> <444973.patch.9f95c2ace2ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444973#discussion_r2366287022
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/linux.section.md b/doc/packages/linux.section.md
> @@ -105,3 +105,57 @@ $ make -C $dev/lib/modules/*/build M=$(pwd)/drivers/net/ethernet/mellanox module
> [...]
> +```
> +
> +The change gets submitted like this:
> +
> +* Confirm the kernels by either booting them directly on hardware or at least smoke-testing with `nixosTests.kernel-generic`.
> +* File a PR against `batch-with-kernel-updates`.
> +  * Add a `backport release-XX.XX` label for an automated backport.
> +    We don't expect many other changes on that branch to require a backport, hence there's no pendant for stable.

"pendant" is an odd word choice here.
