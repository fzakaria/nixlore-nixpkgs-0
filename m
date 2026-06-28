From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: add AGENTS.md and symlink CLAUDE.md
Date: Sun, 28 Jun 2026 22:02:58 +0000
Message-ID: <534657.c4827529314@nixpkgs.nixlore.dev>
In-Reply-To: <534657@nixpkgs.nixlore.dev>
References: <534657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534657#issuecomment-4827529314
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > That's exactly why we should add it, so that the agent follows the guidelines or do you want to constantly point out on each PR that contributing guidelines weren't respected?
> 
> You're missing the point. The automation policy is about "having a human in the loop". Clearly, there was no human in the loop here, otherwise the checklist wouldn't look that way. That `Assisted-by` trailer is supposed to be the guard against agents running without that human in the loop. Agents are not _supposed_ to know that they need to add the trailer - humans are.

There's 900 lines of documentation in CONTRIBUTING.md that contributions needs to respect, that work should be done by agents as much as it can be.

Keeping humans in the loop is a separate issue that shouldn't be conflicted with agent respecting the guidelines.
