From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: new workflow for kernel changes
Date: Sun, 21 Sep 2025 13:50:22 +0000
Message-ID: <444973.rc2366239951@nixpkgs.nixlore.dev>
In-Reply-To: <444973.rc2366238942@nixpkgs.nixlore.dev>
References: <444973@nixpkgs.nixlore.dev> <444973.rc2366238942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444973#discussion_r2366239951
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/periodic-merge-kernel-updates-6h.yml b/.github/workflows/periodic-merge-kernel-updates-6h.yml
> @@ -0,0 +1,41 @@
> [...]
> +      fail-fast: false
> +      # certain branches need to be merged in order, like master->staging-next->staging
> +      # and disabling parallelism ensures the order of the pairs below.
> +      max-parallel: 1
> +      matrix:
> +        pairs:
> +          - from: master
> +            into: batch-with-kernel-updates

Correct.
