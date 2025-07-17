From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] .github/PULL_REQUEST_TEMPLATE: shorten
Date: Thu, 17 Jul 2025 15:58:28 +0000
Message-ID: <425831.rc2213735909@nixpkgs.nixlore.dev>
In-Reply-To: <425831.rc2213663406@nixpkgs.nixlore.dev>
References: <425831@nixpkgs.nixlore.dev> <425831.rc2213663406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425831#discussion_r2213735909
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -10,42 +10,34 @@ For new packages please briefly describe the package or provide a link to its ho
> [...]
> -  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
> -  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
> -  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
> -- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
> -- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
> -- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
> -  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
> -- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)

> Arguably, the unstable copy of rl-25.05 is actually the canonical version, because that is the one that will stick around in the manual when 25.11 is eventually released and we stop rendering the 25.05 manual.

Even though I'm not happy with the status-quo, this is a convincing thought. Right now, we would really need to plan ahead and change the release notes for 25.05 on master already, I see.

Will adjust the commit message accordingly.
