From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Set pname and version for all packages exposed in `packages.json`
Date: Wed, 11 Feb 2026 06:32:14 +0000
Message-ID: <485742.c3882593416@nixpkgs.nixlore.dev>
In-Reply-To: <485742@nixpkgs.nixlore.dev>
References: <485742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485742#issuecomment-3882593416
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the hack, @jopejoe1? Is it setting version to [empty string](https://github.com/NixOS/nixpkgs/blob/9feeb8661e1c14f1c3ad8c59706614fc7445b438/pkgs/top-level/packages-info.nix#L35)? That doesn't seem like a totally crazy way of handling "unversioned" software.

The hack is not that `version` is set to an empty string it's where it is set to an empty string, also that `pname` fallsback to `name` makes it sometimes contain information other than package name.

> Where does something like nixfmt-tree appear on repology? I don't see it here: https://repology.org/projects/?search=Nixfmt&maintainer=&category=&inrepo=&notinrepo=&repos=&families=&repos_newest=&families_newest=.

Repology filters out packages that have an empty `version`.
