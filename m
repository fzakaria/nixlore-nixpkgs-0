From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: migrate python3Packages with toPythonApplication to by-name
Date: Sun, 26 Oct 2025 08:39:18 +0000
Message-ID: <454559.r3380571519@nixpkgs.nixlore.dev>
In-Reply-To: <454559@nixpkgs.nixlore.dev>
References: <454559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454559#pullrequestreview-3380571519
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have a single commit right now - with all kinds of different changes. Please split this stuff up. Fixes for aliases, fixes for packages, pure reformatting of existing expressions (why?), some drops of `meta.mainProgram` (why?) and then all the automated migration. That's different things, they are really hard to review in a single commit, possibly even in a single PR.

The automatic migration should have 0 rebuilds, so shouldn't be in the same PR as build fixes.
