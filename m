From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/pr: block merging PRs when jobs have been cancelled
Date: Tue, 12 Aug 2025 13:20:20 +0000
Message-ID: <433060.c3179318069@nixpkgs.nixlore.dev>
In-Reply-To: <433060@nixpkgs.nixlore.dev>
References: <433060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433060#issuecomment-3179318069
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a probabilistic belief. GHA's semantics are knowable but not obvious at every turn, and this turn -- what happens on timeout? what happens on cancel? what happens on re-run? -- are likely to be no different.

I'm approving because I buy your intent in the PR headmatter and this _looks_ like it will accomplish it. I just have low faith in GHA and given that we can't read the source, we'll have to muddle through with experiments in production.

Experiments I am very glad you're running.
