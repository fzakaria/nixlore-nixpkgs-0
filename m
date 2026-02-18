From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/weblate: fix NixOS test
Date: Wed, 18 Feb 2026 00:18:53 +0000
Message-ID: <491275.c3917760710@nixpkgs.nixlore.dev>
In-Reply-To: <491275@nixpkgs.nixlore.dev>
References: <491275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491275#issuecomment-3917760710
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually I don't have enough RAM to run nixpkgs-review reasonably but this time I managed to get hold of a machine:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 491275`
Commit: `5232f7d621b918ec3c6da21d644b8e916e63ad72`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 20 packages built:

- nixpkgs-manual
- python313Packages.translate-toolkit
- python313Packages.translate-toolkit.dist
- python313Packages.translation-finder
- python313Packages.translation-finder.dist
- python313Packages.weblate-fonts
- python313Packages.weblate-fonts.dist
- python313Packages.weblate-language-data
- python313Packages.weblate-language-data.dist
- python314Packages.translate-toolkit
- python314Packages.translate-toolkit.dist
- python314Packages.translation-finder
- python314Packages.translation-finder.dist
- python314Packages.weblate-fonts
- python314Packages.weblate-fonts.dist
- python314Packages.weblate-language-data
- python314Packages.weblate-language-data.dist
- weblate
- weblate.dist
- weblate.static
