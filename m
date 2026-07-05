From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python314Packages.paste: clean up dependencies, add patch to replace pkg_resources; python314Packages.pyld: 1.0.5 -> 2.0.4; mediagoblin: migrate to pyproject = true, fix dependencies
Date: Sun, 05 Jul 2026 15:51:50 +0000
Message-ID: <538703.c4886630910@nixpkgs.nixlore.dev>
In-Reply-To: <538703@nixpkgs.nixlore.dev>
References: <538703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538703#issuecomment-4886630910
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream developer says

> My hope for a long time has been that we could retire paste out of existence.

Do we really want to keep it alive here?
I definitely won't approve this PR until the patch is based on an upstream PR. See https://github.com/pasteorg/paste/pull/105 for one that makes partial progress.
