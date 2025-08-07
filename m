From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: Document commit prefixes & automatic CI builds
Date: Thu, 07 Aug 2025 09:10:32 +0000
Message-ID: <431688.rc2259652025@nixpkgs.nixlore.dev>
In-Reply-To: <431688.r3096166250@nixpkgs.nixlore.dev>
References: <431688@nixpkgs.nixlore.dev> <431688.r3096166250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431688#discussion_r2259652025
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -529,6 +529,37 @@ Package upgrades with more extensive changes require more verbose commit message
>  Pull requests should not be squash-merged, as this discards information including detail from commit messages, GPG signatures, and authorship.
>  Many pull requests don't make sense as a single commit anyway.
>  
> +#### Git Commit Prefixes & Automatic CI Builds
> +[git-commit-prefixes]: #git-commit-prefixes
> +
> +When changing a package `pkg-name`, use it as a prefix for the commit title as
> +in the following example:

Please use "one sentence per line" structure as advised in the contribution guidelines: https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#one-sentence-per-line

(also for all the remaining text below)

```suggestion
When changing a package `pkg-name`, use it as a prefix for the commit title as in the following example:
```
