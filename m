From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ansel: fix compilation, remove libsoup_2_4 and make improvements
Date: Mon, 18 Aug 2025 15:12:13 +0000
Message-ID: <432089.c3197335091@nixpkgs.nixlore.dev>
In-Reply-To: <432089@nixpkgs.nixlore.dev>
References: <432089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432089#issuecomment-3197335091
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only reason I thought to do it the same is that they're more or less the same package, same dependencies, so why have two different ways of doing things?

We're not having two different ways of doing it. We're doing it exactly the same way in both, but simpler - because we moved the symlink thing into `saxon`. So both packages just need to happily consume that now.
