From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: add AGENTS.md and symlink CLAUDE.md
Date: Sun, 28 Jun 2026 21:23:56 +0000
Message-ID: <534657.c4827436652@nixpkgs.nixlore.dev>
In-Reply-To: <534657@nixpkgs.nixlore.dev>
References: <534657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534657#issuecomment-4827436652
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > a PR where even all of 2 lines of a diff were LLM-generated, according to the disclosure trailer.
> 
> I mean, seriously... you ran **NixOS tests** for that change according to your checklist? `lib/tests` and `pkgs/tests`? You **built** this on x86_64-linux? I'm just going to assume, in good faith, that you did not actually check the list yourself. And this is what you want coding agents to do for themselves? Add this file so they can check that last box for you?
> 
> This is just terrible. Precisely why we should not have this.

That's exactly why we should add it, so that the agent follows the guidelines or do you want to constantly point out on each PR that contributing guidelines weren't respected?
