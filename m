From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: new workflow for kernel changes
Date: Sun, 21 Sep 2025 14:37:07 +0000
Message-ID: <444973.rc2366257993@nixpkgs.nixlore.dev>
In-Reply-To: <444973.patch.9f95c2ace2ba@nixpkgs.nixlore.dev>
References: <444973@nixpkgs.nixlore.dev> <444973.patch.9f95c2ace2ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444973#discussion_r2366257993
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/periodic-merge-6h.yml b/.github/workflows/periodic-merge-6h.yml
> @@ -35,6 +35,8 @@ jobs:
>              into: staging-next
>            - from: staging-next
>              into: staging
> +          - from: master
> +            into: batch-with-kernel-updates

nit: If there is not too much action going on on this branch, you *can* also put this into the 24h file instead, similar to haskell-updates.
