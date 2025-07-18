From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/PULL_REQUEST_TEMPLATE: shorten inline comments
Date: Fri, 18 Jul 2025 10:05:22 +0000
Message-ID: <426309.c3088889701@nixpkgs.nixlore.dev>
In-Reply-To: <426309@nixpkgs.nixlore.dev>
References: <426309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426309#issuecomment-3088889701
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before I address this pr itself, I'd like to ~~rant about~~ _clarify_ a subtle difference between _encouraging_ better contributions vs _expecting_ high quality contributions.

I'm not saying you _are_ advocating for perfection, but I worry that without clarification it could be interpreted that way and/or become a slippery slope in that direction.

> We'll somehow need to find a way to motivate authors to understand the contribution guidelines first, before they open the PR - so that they already have the changelog sorted out.

I don't think this is an achievable goal, at least for the majority of (new or casual) authors.

I'm all for encouraging contributors to read guidance, but the harder we push for this being an expectation or prerequisite, the more friction we create for contributors.

I don't think it is controversial to say that most people learn best via practical experience. In this case that means the best way to learn to contribute to nixpkgs is to attempt contribute to nixpkgs. By definition, this means mistakes will be made, and that is ok.

The more (or the more prominently) we reference guidance like CONTRIBUTING.md, the more likely people are to know it exists and the more likely they are to read or reference it; but the more we _insist_ upon it being read, the more likely we are to discourage new contributors (who may otherwise grow into experienced contributors).

I don't recall how much documentation I consumed before/while creating my first PRs, but I can guarantee I didn't read CONTRIBUTING.md cover-to-cover!

TL;DR: Encourage reading docs, but don't discourage creating (imperfect) PRs.

---

> The notes about the changelog or the upstream homepage are important.. but are too late to add here. They should already be in the commit 

Yes, they are technically too late. However even so, a reminder about something that should already have been done can still cause someone to go back and amend their commits before continuing with the PR.

I don't think the template _not being the ideal place_ to learn or be reminded of some important guidance means it definitely shouldn't be there. Rather, I think this can be judged on a case-by-case basis. This comment isn't an argument either way for this specific reminder, though.

I'll address this in the relevant thread, but I suspect we can compromise here.
