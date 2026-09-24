From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtksourceview4: prevent Xvfb reset during tests
Date: Thu, 24 Sep 2026 21:46:50 +0000
Message-ID: <566623.c5822782160@nixpkgs.nixlore.dev>
In-Reply-To: <566623@nixpkgs.nixlore.dev>
References: <566623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566623#issuecomment-5822782160
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GTKSourceView 4 sometimes loses its test display between tests. I ran `nixpkgs-review pr 566623 --tests --package gtksourceview4 --package gtksourceview5` at commit `86c298be9a00105479cba56f6638bd60e728eff7`. Both packages and their package tests built on x86_64 Linux.

This is a historical result. I later narrowed the PR to GTKSourceView 4 and tested that final change separately, as described in the PR body.

I generated the build report with `nixpkgs-review` and prepared this summary with OpenAI Codex (GPT-6). I reviewed this comment before posting.
