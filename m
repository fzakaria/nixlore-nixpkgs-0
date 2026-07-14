From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sox: fix version scheme
Date: Tue, 14 Jul 2026 17:54:42 +0000
Message-ID: <541888.c4972323925@nixpkgs.nixlore.dev>
In-Reply-To: <541888@nixpkgs.nixlore.dev>
References: <541888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541888#issuecomment-4972323925
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems `42b3557e13e0fe01a83465b672d89faddbe65f49` is a few commits after `45b161d73ec087a8e003747b1aed07cd33589bca` (tag sox-14.4.2), not sure if we want to move our pointer to the tag, or leave as is with the unstable marker. This package doesn't seem to have any maintainer, but does seem to have lots of packages that rely on it, and sox-14.4.2 seems to have been made on 2015-02-22, with the last commit (made from a `--depth=1` clone, since I didn't want to get the whole repo) seemingly in 2024-05-30, maybe we do want to make it `14.4.2-unstable-2024-05-30` (commit `f3094754a7c2a7e55c35621d20fa9945736e72df`) instead?

There seems to also be sox_ng, a fork, and possibly a successor?, which is on nixpkgs, but with a outdated version (14.7.1.2 vs [14.8.0.1](https://codeberg.org/sox_ng/sox_ng/releases/tag/sox_ng-14.8.0.1) (released 2026-05-26) /cc @fpletz (maintainer of it)
