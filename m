From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] AGENTS.md: add instructions for LLMs
Date: Tue, 06 Oct 2026 04:55:31 +0000
Message-ID: <570711.c6009616318@nixpkgs.nixlore.dev>
In-Reply-To: <570711@nixpkgs.nixlore.dev>
References: <570711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570711#issuecomment-6009616318
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure I follow how an AGENT.md that says automated actions are not welcome here isn't aligned with our current policy with limited LLM use. 

My intention with this change was to reduce maintainer burden by adding a guardrail that would hopefully stop over eager agents from opening slop issues and PRs. The best way to speed things up is to not have to do them at all, which is the goal of this change.

Currently such an agent relies on hallucinating correctly and reading the CONTRIBUTING.md in order to know the repo's stance on agents. Maintainers then have to review the issue and possibly even ban the user which are all manual actions. With this change hopefully such an agent instead raises the issue to it's human to take the proper steps 

---

This is a good example of an over eager agent where the human did not realize until it was too late. https://www.theverge.com/ai-artificial-intelligence/1001886/meta-muse-ai-facebook-marketplace-security-concerns

All major labs are coming out with similar autonomous agents (GrokBot, Dots, Muse, etc.) and more and more folks are going to start using them. Not having an AGENTS.md opens the project up for more incoming slop. Having an AGENTS.md mitigates some, not all, of the slop.
