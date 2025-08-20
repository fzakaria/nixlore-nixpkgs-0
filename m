From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ISSUE_TEMPLATE: add the package request stub
Date: Wed, 20 Aug 2025 18:02:20 +0000
Message-ID: <434609.rc2288914629@nixpkgs.nixlore.dev>
In-Reply-To: <434609.rc2288910748@nixpkgs.nixlore.dev>
References: <434609@nixpkgs.nixlore.dev> <434609.rc2288910748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434609#discussion_r2288914629
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/10_package_request.yml b/.github/ISSUE_TEMPLATE/10_package_request.yml
> @@ -0,0 +1,31 @@
> [...]
> +              https://raw.githubusercontent.com/NixOS/nixos-artwork/refs/heads/master/logo/nixos.svg
> +            </picture>
> +           <https://nixos.org>
> +
> +
> +        Thank you for your interest in packaging new software in Nixpkgs. Unfortunately, in order to mitigate the unsustainable growth of unmaintained packages, **Nixpkgs is no longer using package requests to coordinate new package additions**.
> +
> +        That said, **we encourage you to [contribute](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package) this package as a Pull Request yourself** - anyone can [become a package maintainer](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md)! Should you need any help during packaging, feel free to reach out on [Matrix](https://matrix.to/#/#dev:nixos.org) or [Discourse](https://discourse.nixos.org/c/dev/14). You are also welcome to open custom _Tracking_ issues if you would like the assistance of other volunteers in packaging a software ecosystem.

> That said, **we encourage you to [contribute] this package as a Pull Request yourself** - anyone can [become a package maintainer]! Should you need any help during packaging, feel free to reach out on [Matrix] or [Discourse].

Wording nit-picks:

I'd attempt to simplify the phrasing along the lines of:

> That said, **we encourage you to [contribute] this package yourself, via a Pull Request** — anyone can [become a package maintainer]! Should you need help, feel free to reach out on [Matrix] or [Discourse].


---

> You are also welcome to open custom _Tracking_ issues if you would like the assistance of other volunteers in packaging a software ecosystem.

This seems do imply that nixpkgs _does_ allow "package request" issues... I suspect we can find a wording that implies such issues should always be attached to WIP code, draft PRs, etc?

Also, should that sentence link to the "blank issue" template?
