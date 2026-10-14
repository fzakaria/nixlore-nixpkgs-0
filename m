From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adding wrxvt terminal emulator
Date: Wed, 14 Oct 2026 09:38:06 +0000
Message-ID: <573389.c6165399292@nixpkgs.nixlore.dev>
In-Reply-To: <573389@nixpkgs.nixlore.dev>
References: <573389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573389#issuecomment-6165399292
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some criteria listed in the document linked.  For example:

> A good estimate is checking upstream issues and pull requests, or other software repositories.

Looks like there current are 0 issues, 0 PRs from others, and 0 other repositories that contain this project as per [Repology](https://repology.org/projects/?search=wrxvt).

> how is a software supposed to be used by others if no one is willing to package and distribute it?

Packaging in the upstream directly doesn't require this package to be added to Nixpkgs.  For example, users could add your upstream repository as a flake input, or use it from the [Nix User Repository (NUR)](https://github.com/nix-community/NUR).
