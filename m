From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: new workflow for kernel changes
Date: Sun, 21 Sep 2025 13:52:59 +0000
Message-ID: <444973.rc2366241041@nixpkgs.nixlore.dev>
In-Reply-To: <444973.patch.9f95c2ace2ba@nixpkgs.nixlore.dev>
References: <444973@nixpkgs.nixlore.dev> <444973.patch.9f95c2ace2ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444973#discussion_r2366241041
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -495,6 +495,34 @@ In order to help the decision, CI automatically assigns [`rebuild` labels](https
>  As a rule of thumb, if the number of rebuilds is **500 or more**, consider targeting the `staging` branch instead of `master`; if the number is **1000 or more**, the pull request causes a mass rebuild, and should target the `staging` branch.
>  See [previously merged pull requests to the staging branches](https://github.com/NixOS/nixpkgs/issues?q=base%3Astaging+-base%3Astaging-next+is%3Amerged) to get a sense for what changes are considered mass rebuilds.
>  
> +Please note that changes to the Linux kernel are an exception to this rule. These PRs go to `batch-with-kernel-updates`,
> +see [the next section for more context](#changes-rebuilding-all-tests).

Please use the "one sentence per line" style as mentioned in the contributing guidelines for all the docs / readmes.

```suggestion
Please note that changes to the Linux kernel are an exception to this rule.
These PRs go to `batch-with-kernel-updates`, see [the next section for more context](#changes-rebuilding-all-tests).
```

etc.
