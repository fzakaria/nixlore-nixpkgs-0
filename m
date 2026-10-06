From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] AGENTS.md: add instructions for LLMs
Date: Tue, 06 Oct 2026 04:10:53 +0000
Message-ID: <570711.c6009162575@nixpkgs.nixlore.dev>
In-Reply-To: <570711@nixpkgs.nixlore.dev>
References: <570711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570711#issuecomment-6009162575
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand that a decision was made in the past but I think it would be worth reconsidering it as a guardrail to help curb slop issues and PRs. To add more a more programmers are using LLMs to the point where future generations of programmers are being taught how to program with gen ai tools from college. This probably also includes autonomous agent loops like GrokBot, Muse, and Dots.

- https://www.engineering.columbia.edu/about/news/adapting-computer-science-education-changing-tech-landscape
- https://www.mines.edu/news/all-news/2026/computer-science-curriculum-tackles-ais-growing-influence-head-on-.html
- https://www.boisestate.edu/coen-cs/2025/07/25/computer-science-education-in-the-age-of-ai/

I personally think I have done a decent job capturing the intent behind https://github.com/NixOS/nixpkgs/pull/544374 and other issues I found while meeting gen ai  users half way as coding harnesses auto inject AGENTS.md content into context. 

That said, this part of the issue didn't quite make sense to me. 

> Including an AGENTS.md has become a social signal for how friendly a project is to AI contributions. Several long-time contributors have expressed that they would feel less interested in contributing to nixpkgs if the project began to "signal" in this way. What's more, even if we did accept the file, the exact contents are controversial, as demonstrated by the multiple PRs and suggested changes. If individual contributors find value in an AGENTS.md, gitignoring it allows them to include it themselves.

Nixpkgs already accepts LLM assisted commits and the contents of the AGENTS.md being auto injected into the coding harness's context actively signals against being overly friendly with AI contribution. It also adds a way to signal PRs that have not been properly reviewed as well. https://github.com/NixOS/nixpkgs/pull/570711/changes#diff-a54ff182c7e8acf56acfd6e4b9c3ff41e2c41a31c9b211b2deb9df75d9a478f9R17-R25
