From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] .github/PULL_REQUEST_TEMPLATE: shorten
Date: Thu, 17 Jul 2025 16:28:14 +0000
Message-ID: <425831.rc2213800199@nixpkgs.nixlore.dev>
In-Reply-To: <425831.rc2213777550@nixpkgs.nixlore.dev>
References: <425831@nixpkgs.nixlore.dev> <425831.rc2213777550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425831#discussion_r2213800199
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -10,42 +10,34 @@ For new packages please briefly describe the package or provide a link to its ho
> [...]
> -
> -Add a :+1: [reaction] to [pull requests you find important].
> -
> -[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
> -[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc
> +- Tested:
> +  - [ ] [NixOS tests] in [nixos/tests].
> +  - [ ] [Package tests] at `passthru.tests`.

I don't like to group "nixpkgs-review" with "tests". That's two distinct things for me. Also see my argument in https://github.com/NixOS/nixpkgs/pull/425516#discussion_r2213773561, where I propose to have these in the two different sections, even.

I consider this too controversial (for me, at least!) for this PR.
