From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resholve.mkDerivation: set `strictDeps` & `__structuredAttrs` to true
Date: Mon, 15 Jun 2026 16:14:59 +0000
Message-ID: <521001.c4709948886@nixpkgs.nixlore.dev>
In-Reply-To: <521001@nixpkgs.nixlore.dev>
References: <521001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521001#issuecomment-4709948886
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ofborg should try to build resholve's passthru tests if you change the commit short to just `resholve:`.

We can also run nixpkgs-review with `-a` (or `-p`)[^1] `resholve.tests`.

_(let's see if [this run](https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/27560066602) has enough resources to complete)_

[^1]: `-a` package attrs in "addition" to the PR's rebuilds, `-p` specifies packages _instead of_ the PR's rebuilds, `-P` excludes attrs from the PR's rebuilds.
