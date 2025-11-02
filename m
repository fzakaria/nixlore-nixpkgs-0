From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/bot: allow maintainers to merge backports
Date: Sun, 02 Nov 2025 11:20:09 +0000
Message-ID: <451324.rc2484764592@nixpkgs.nixlore.dev>
In-Reply-To: <451324.patch.91c4d9236b2b@nixpkgs.nixlore.dev>
References: <451324@nixpkgs.nixlore.dev> <451324.patch.91c4d9236b2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451324#discussion_r2484764592
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/README.md b/ci/README.md
> @@ -42,9 +42,11 @@ These issues effectively list PRs the merge bot has interacted with.
> [...]
> -- The PR targets `master`, `staging`, or `staging-next`.
> -- The PR only touches files located under `pkgs/by-name/*`.
> -- The PR is authored by [@r-ryantm](https://nix-community.github.io/nixpkgs-update/r-ryantm/) or a [committer][@NixOS/nixpkgs-committers].
> +- The PR targets one of the [development branches](#branch-classification).
> +- The PR only touches packages located under `pkgs/by-name/*`.
> +- The PR is either:
> +  - authored by [@r-ryantm](https://nix-community.github.io/nixpkgs-update/r-ryantm/) or a [committer][@NixOS/nixpkgs-committers], or
> +  - an automated backport created by label.

It feels odd that the wording here is so different to the checklist item:

> an automated backport created by label.

> Backport by nixpkgs-ci.

Ideally, these would be more harmonised.
