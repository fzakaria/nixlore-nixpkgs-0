From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: add AGENTS.md and symlink CLAUDE.md
Date: Wed, 15 Jul 2026 20:59:47 +0000
Message-ID: <534657.c4985225803@nixpkgs.nixlore.dev>
In-Reply-To: <534657@nixpkgs.nixlore.dev>
References: <534657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534657#issuecomment-4985225803
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Why are we accommodating to individuals who are too lazy to read a markdown file? Or at least even point their agent at it? It's as simple as opening up their agent of choice and saying "Read CONTRIBUTING.md". If they're not willing to do that, do we really want their contribution? No. We do not. They won't learn, they won't come back, they won't do anything substantive. It'll just be up to us who do stick around to deal with the aftermath.
> 
> We're not particularly interested in accomodating lazy LLM users. Our interest is in accomodating maintainers and reviewers, to reduce the burden of low quality, non-compliant contributions from people who haven't taken steps to understand and comply with the policy. From what we can tell, this change would improve that situation, by making it less likely LLMs would create those extractive contributions in the first place.

I think this is an important disagreement!

@ethancedwards8's [sorry for the previous misattribution!] argument highlights the qualities of the contributor. Open source, like most things, is ultimately about relationships between people. New contributors to projects learn how to contribute better thanks to the time that maintainers invest in reviewing their contributions; in a healthy project, this is a self-reinforcing cycle. Maintainers are motivated to guide contributors towards success in part because of the potential for return on their investment. Some contributors ‘default’ on that investment — they do a drive-by and never come back, or they don't pick up the skills needed to level up — and that's okay in the long run over enough contributors. But if you get an early signal that a contributor isn't going to be able to pay the time investment back or forward, then it's reasonable to gently discourage them from continuing to waste their and your time. The quality of the PR is secondary; it's only relevant in so much as it may represent that early warning signal. A flawed PR from a promising contributor can be improved with review; that's what it's for! So by using AGENTS.md as a tool to convert flawed PRs from not-promising contributors to acceptable PRs, we are cutting open that feedback cycle and damaging the engine that makes open source work.

@alyssais's argument highlights the quality of the contribution. Maintaining Nixpkgs is an immense amount of work, and it's a miracle that we get as many people as we have to continue to push Sisyphus's rock up this hill. Every little bit counts, and the community thrives on the number of acceptable-quality contributions it gets. Low-quality contributions, on the other hand, tax the project by consuming maintainers' time to review. In this argument, this tax is simply a cost, not an investment. If we can eliminate the cost by using any tool at our disposal to transmute low-quality contributions into acceptable-quality ones, that will directly benefit the maintainers.

Which point of view best encapsulates our community value of [‘people come first’](https://nixos.org/governance/#community-values-people)? I'm sympathetic to the harm reduction argument. But we need *both* to keep pushing the rock today, and have enough people around to push the rock tomorrow.

Can we find a compromise? Is there an approach that cuts off low-quality contributions without cutting open the virtuous cycle that trains tomorrow's maintainers?

I think there is a spectrum of encouragement/discouragement, with this PR's current text on one end, and [GTFO](https://github.com/NixOS/nixpkgs/pull/534657#pullrequestreview-4588034741) on the other, that may be worth exploring. Is there some wording that shows folks to the door if their LLM workflow suggests they aren't interested in doing things that level them up as contributors, like reading contributing docs with their own eyeballs, without being antagonistic to contributors who simply haven't reached the maturity needed to do things like look for contributing docs reflexively the first time they go to clone a repo?
