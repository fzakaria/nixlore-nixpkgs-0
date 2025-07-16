From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] .github/PULL_REQUEST_TEMPLATE: shorten
Date: Wed, 16 Jul 2025 16:41:12 +0000
Message-ID: <425831.rc2210942049@nixpkgs.nixlore.dev>
In-Reply-To: <425831.patch.7288dfa6c204@nixpkgs.nixlore.dev>
References: <425831@nixpkgs.nixlore.dev> <425831.patch.7288dfa6c204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425831#discussion_r2210942049
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -1,51 +1,41 @@
> [...]
> -
> -[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
> -[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc
> +- Tested:
> +  - [ ] [NixOS test][1] in [nixos/tests][2]
> +  - [ ] [package tests][3] at `passthru.tests`
> +  - [ ] tests in [lib/tests][4] or [pkgs/test][5] for functions and "core" functionality
> +- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage][7].

I was hoping we would actually remove this. For something that's just a package bump, I don't think `nixpkgs-review` is very helpful. It's great for changes heading to `staging`, to see what builds fail - but encouraging new contributors to use it doesn't really make sense IMO.
