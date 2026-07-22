From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Clarify requirements to add maintainers to packages
Date: Wed, 22 Jul 2026 22:10:57 +0000
Message-ID: <508793.rc3634166108@nixpkgs.nixlore.dev>
In-Reply-To: <508793.rc3132125984@nixpkgs.nixlore.dev>
References: <508793@nixpkgs.nixlore.dev> <508793.rc3132125984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508793#discussion_r3634166108
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/README.md b/maintainers/README.md
> @@ -31,6 +31,14 @@ Commit access to the Nixpkgs repository is not required for that.
>  
>  In order to do so, add yourself to the [`maintainer-list.nix`](./maintainer-list.nix), and then to the desired package's `meta.maintainers` list, and send a PR with the changes.
>  
> +Adding someone to `meta.maintainers` is not a simple mechanical change, even for packages that currently have no maintainers.
> +Maintainers can use the [nixpkgs-merge-bot](../ci/README.md#nixpkgs-merge-bot) to merge certain pull requests for packages they maintain, including their own backports, so maintainer additions grant real privileges and must be reviewed accordingly.
> +
> +Reviewers and committers are responsible for making sure maintainer additions receive deliberate review before merging.
> +If the package already has maintainers, that includes making sure the current maintainers are notified on the PR, that their consent is collected, and that they are given time to reply before merging.

@alyssais I think I have addressed this concern. Please revisit your request for changes.
