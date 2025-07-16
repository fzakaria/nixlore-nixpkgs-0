From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] .github/PULL_REQUEST_TEMPLATE: shorten
Date: Wed, 16 Jul 2025 17:02:09 +0000
Message-ID: <425831.rc2210993590@nixpkgs.nixlore.dev>
In-Reply-To: <425831.rc2210950736@nixpkgs.nixlore.dev>
References: <425831@nixpkgs.nixlore.dev> <425831.rc2210950736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425831#discussion_r2210993590
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/PULL_REQUEST_TEMPLATE.md b/.github/PULL_REQUEST_TEMPLATE.md
> @@ -1,51 +1,41 @@
> [...]
> +  - [ ] tests in [lib/tests][4] or [pkgs/test][5] for functions and "core" functionality
> +- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage][7].
> +- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
> +- [Nixpkgs 25.11 Release Notes][nixpkgs-25.11]
> +  - [ ] Package update: when the change is major or breaking.
> +- [NixOS 25.11 Release Notes][nixos-25.11]
> +  - [ ] Module addition: when adding a new NixOS module.
> +  - [ ] Module update: when the change is significant.

Yes, I agree with moving them to the contribution docs. Out of scope for here, but I thought about the same thing.

Making them one section is not as easy, because the links are different release notes for nixpkgs and nixos. So the distinction makes sense.
