From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql: out-of-cycle minor releases
Date: Wed, 04 Mar 2026 12:18:44 +0000
Message-ID: <496297.c3997200332@nixpkgs.nixlore.dev>
In-Reply-To: <496297@nixpkgs.nixlore.dev>
References: <496297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496297#issuecomment-3997200332
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport done as well.

Note: I did not bother with updating `libpq`, because these regressions are server-only, so it doesn't matter for libpq. We can bump that on the next regular update.
