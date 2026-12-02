From: "joaosreis" <joaosreis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openonload: Fix build -Wno-error=unused-but-set-variable
Date: Wed, 02 Dec 2026 16:59:43 +0000
Message-ID: <588197.r6155397761@nixpkgs.nixlore.dev>
In-Reply-To: <588197@nixpkgs.nixlore.dev>
References: <588197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588197#pullrequestreview-6155397761
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I've reproduced the build failure and confirmed that adding `"-Wno-error=unused-but-set-variable"` to `CFLAGS` makes the build succeed. However, as someone else said, I'd recommend using `env.NIX_CFLAGS_COMPILE = "-Wno-error=unused-but-set-variable";` instead, unless there's a clear reason against.
