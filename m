From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: new workflow for kernel changes
Date: Sun, 05 Oct 2025 10:55:02 +0000
Message-ID: <444973.rc2404415845@nixpkgs.nixlore.dev>
In-Reply-To: <444973.patch.9f95c2ace2ba@nixpkgs.nixlore.dev>
References: <444973@nixpkgs.nixlore.dev> <444973.patch.9f95c2ace2ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444973#discussion_r2404415845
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

See https://github.com/NixOS/org/pull/172, the branch is created with the name `staging-nixos` now.


```suggestion
            into: staging-nixos
```
