From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Clarify requirements to add maintainers to packages
Date: Sat, 11 Apr 2026 10:38:00 +0000
Message-ID: <508793.rc3067900054@nixpkgs.nixlore.dev>
In-Reply-To: <508793.patch.1352d13129b4@nixpkgs.nixlore.dev>
References: <508793@nixpkgs.nixlore.dev> <508793.patch.1352d13129b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508793#discussion_r3067900054
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/README.md b/maintainers/README.md
> @@ -31,6 +31,14 @@ Commit access to the Nixpkgs repository is not required for that.
> [...]
>  In order to do so, add yourself to the [`maintainer-list.nix`](./maintainer-list.nix), and then to the desired package's `meta.maintainers` list, and send a PR with the changes.
>  
> +Adding someone to `meta.maintainers` is not a simple mechanical change, even for packages that currently have no maintainers.
> +Maintainers can use the [nixpkgs-merge-bot](../ci/README.md#nixpkgs-merge-bot) to merge certain pull requests for packages they maintain, so maintainer additions grant real privileges and must be reviewed accordingly.
> +
> +Reviewers and committers are responsible for making sure maintainer additions receive deliberate review before merging.
> +If the package already has maintainers, that includes making sure the current maintainers are notified on the PR, that their consent is collected, and that they are given time to reply before merging.
> +For most packages, that means waiting at least a week, just like for other non-endorsed changes affecting a maintained package.

Could this possibly be enforced by an action?
