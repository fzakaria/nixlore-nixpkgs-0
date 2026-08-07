From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust_1_97: build against LLVM 22
Date: Fri, 07 Aug 2026 10:11:21 +0000
Message-ID: <544495.c5215702324@nixpkgs.nixlore.dev>
In-Reply-To: <544495@nixpkgs.nixlore.dev>
References: <544495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544495#issuecomment-5215702324
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why in the world your agent requested so many reviewers, I don’t know. _sigh_

In OP's defence, I think [that's down to @nixpkgs-ci](https://github.com/NixOS/nixpkgs/pull/544495#event-28319439580). Changes that correctly target `staging` seem to always get a wide and semi-random selection of review requests, I assume because the bot picks reviewers from the list of maintainers of affected packages, and something that ought to go into `staging` will, almost by definition, affect a lot of packages.
