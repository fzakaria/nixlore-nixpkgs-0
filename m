From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-git-prompt: drop
Date: Sun, 07 Sep 2025 08:06:21 +0000
Message-ID: <437745.c3263575216@nixpkgs.nixlore.dev>
In-Reply-To: <437745@nixpkgs.nixlore.dev>
References: <437745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437745#issuecomment-3263575216
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A couple of things went wrong here, imho:

- @league as a maintainer was pinged, but should have been given [a week to respond](https://github.com/NixOS/nixpkgs/tree/master/maintainers#definition-and-role-of-the-maintainer). Such a change should not be merged within a day.
- "and no longer works properly" should really be explained, maybe with an example. *What* is not working anymore? The build? At run-time? What exactly / how can we tell?

> Your commit message refers to a different github repo to what was actually used by this package's `src` attribute.

To be fair that fork also hasn't been updated in 7 years. Also, this repo is still referenced as the `meta.homepage` of the package, so that's the natural place to look for. This should really be fixed.

https://github.com/zsh-git-prompt/zsh-git-prompt has been last committed to last year, would it make sense to switch to that?

@rvl feel free to open a PR to revert. But if you do, please make sure to fix the package, bring it up to today's standards, use the right fork consistently and please also add yourself as the maintainer.
