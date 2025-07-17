From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] .github/PULL_REQUEST_TEMPLATE: shorten
Date: Thu, 17 Jul 2025 16:30:26 +0000
Message-ID: <425831.rc2213804317@nixpkgs.nixlore.dev>
In-Reply-To: <425831.rc2213787673@nixpkgs.nixlore.dev>
References: <425831@nixpkgs.nixlore.dev> <425831.rc2213787673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425831#discussion_r2213804317
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -10,42 +10,34 @@ For new packages please briefly describe the package or provide a link to its ho
> [...]
> +- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
> +- [Nixpkgs Release Notes]
> +  - [ ] Package update: when the change is major or breaking.
> +- [NixOS Release Notes]
> +  - [ ] Module addition: when adding a new NixOS module.
> +  - [ ] Module update: when the change is significant.
> +- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and others READMEs.
> +

The CI action is more about consistency - because **if** we deem this footer important, then it must be on **all** PRs. It doesn't make sense to only encourage voting on *some* PRs, but not on others - that will just skew the result (assuming this footer really encourages people to vote).
