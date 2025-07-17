From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] .github/PULL_REQUEST_TEMPLATE: shorten
Date: Thu, 17 Jul 2025 16:32:02 +0000
Message-ID: <425831.rc2213807442@nixpkgs.nixlore.dev>
In-Reply-To: <425831.rc2213784654@nixpkgs.nixlore.dev>
References: <425831@nixpkgs.nixlore.dev> <425831.rc2213784654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425831#discussion_r2213807442
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -10,42 +10,34 @@ For new packages please briefly describe the package or provide a link to its ho
> [...]
> -[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc
> +- Tested:
> +  - [ ] [NixOS tests] in [nixos/tests].
> +  - [ ] [Package tests] at `passthru.tests`.
> +  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
> +- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
> +- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
> +- [Nixpkgs Release Notes]

Splitting into sections would go into the territory of #425516, which I specifically don't intend to do here.
