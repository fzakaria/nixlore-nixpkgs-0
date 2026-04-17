From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Clarify requirements to add maintainers to packages
Date: Fri, 17 Apr 2026 14:21:07 +0000
Message-ID: <508793.rc3100988529@nixpkgs.nixlore.dev>
In-Reply-To: <508793.patch.1352d13129b4@nixpkgs.nixlore.dev>
References: <508793@nixpkgs.nixlore.dev> <508793.patch.1352d13129b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508793#discussion_r3100988529
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/README.md b/maintainers/README.md
> @@ -31,6 +31,14 @@ Commit access to the Nixpkgs repository is not required for that.
>  
>  In order to do so, add yourself to the [`maintainer-list.nix`](./maintainer-list.nix), and then to the desired package's `meta.maintainers` list, and send a PR with the changes.
>  
> +Adding someone to `meta.maintainers` is not a simple mechanical change, even for packages that currently have no maintainers.
> +Maintainers can use the [nixpkgs-merge-bot](../ci/README.md#nixpkgs-merge-bot) to merge certain pull requests for packages they maintain, so maintainer additions grant real privileges and must be reviewed accordingly.

I think this should emphasize that maintainers can backport and merge changes that are not suitable for stable. To me that's the biggest risk, since in the other cases of maintainer merges, there's some other process with greater authority that's ultimately responsible for the change (either the update script, or a committer that has opened a PR).
