From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: add AGENTS.md and symlink CLAUDE.md
Date: Mon, 29 Jun 2026 21:35:01 +0000
Message-ID: <534657.c4837274965@nixpkgs.nixlore.dev>
In-Reply-To: <534657@nixpkgs.nixlore.dev>
References: <534657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534657#issuecomment-4837274965
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nixpkgs review is always scrutinized into oblivion, whether it's written by human hands or not.

This used to be the case but is no longer true. Sometimes the original PR (authored by a person? An LLM? Who can prove it.) and a single bot that ran nixpgs-review is all it takes to get merged.

I'm opposed to this change. If you need this level of hand holding to run your agent, you probably aren't using it in a way we'd want to encourage anyway. Giving a robot a template to fill out to game the system that was supposed to verify that a human was in the loop is counterproductive.
