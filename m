From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Clarify requirements to add maintainers to packages
Date: Sat, 18 Apr 2026 19:55:04 +0000
Message-ID: <508793.rc3105741826@nixpkgs.nixlore.dev>
In-Reply-To: <508793.rc3100988529@nixpkgs.nixlore.dev>
References: <508793@nixpkgs.nixlore.dev> <508793.rc3100988529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508793#discussion_r3105741826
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
> +Maintainers can use the [nixpkgs-merge-bot](../ci/README.md#nixpkgs-merge-bot) to merge certain pull requests for packages they maintain, so maintainer additions grant real privileges and must be reviewed accordingly.

I'd prefer if we don't rehash particular rules that the bot operates under here in detail, but I added a brief specific notion of backports being a particular area of concern. Let me know if it's not enough.
