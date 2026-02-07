From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Set pname and version for all packages exposed in `packages.json`
Date: Sat, 07 Feb 2026 21:51:20 +0000
Message-ID: <485742.c3865565017@nixpkgs.nixlore.dev>
In-Reply-To: <485742@nixpkgs.nixlore.dev>
References: <485742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485742#issuecomment-3865565017
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really have an idea of how to nicely handle packages that don't have a sensible version.

The main reason for adding `pname` and `version` to these packages is that currently we are using a [dirty hack](https://github.com/NixOS/nixpkgs/blob/master/pkgs%2Ftop-level%2Fpackages-info.nix#L31-L35) to set those keys anyway for packages that get exposed in our `packages.json`, and if we don't set those services like repology.org will break.

Note: This is not abot all packages, just the ones exposed in search.nixos.org
