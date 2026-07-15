From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: add AGENTS.md and symlink CLAUDE.md
Date: Wed, 15 Jul 2026 19:54:18 +0000
Message-ID: <534657.c4984713552@nixpkgs.nixlore.dev>
In-Reply-To: <534657@nixpkgs.nixlore.dev>
References: <534657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534657#issuecomment-4984713552
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not saying that the majority should always make the decision, far from it. But once you take the position of the minority, you need good arguments - which _includes_ considering the majority's position. This has not happened here.

I'm a bit confused by this response, because we did consider the opposing position in our response:

- > We can understand the argument that an AGENTS.md file could result in more contributions that appear to follow the policy but nonetheless violate it.
  >
  > However, …

- > We understand that the presence alone of an AGENTS.md file could be seen as an endorsement by some, but as with the decision to propose an explicit policy in the first place, we believe that the burden of policy‐violating contributions on maintainers outweighs this

We don't intend to force this through if there is a consensus against it.  From our perspective, we were requested to give our opinion on a controversial PR, and so we did.  We have not merged the PR.  This is not the end of the discussion.  If there is clear consensus against this change, we will not merge it.  If there ends up being a continued deadlock, then ultimately it is our responsibility to resolve it, but we would always prefer to see decisions reached by consensus where possible.

---

> This is about _protecting those, who can't otherwise get away from LLMs_.

Our premise, based on experimentation, is that this change will make it more likely that contributions where an LLM has been involved are clearly marked as such and otherwise follow the policy.  Leaving things as they are means, as far as we can tell, that there will be more instances of reviewers having to triage fully-automated contributions that never had a person in the loop, or to squint to try to guess whether an LLM might be responsible for the thing they're reviewing.  Surely that doesn't help people who want to get away from LLMs?

We think we can set boundaries regardless of whether this file exists.

---

> Why are we accommodating to individuals who are too lazy to read a markdown file? Or at least even point their agent at it? It's as simple as opening up their agent of choice and saying "Read CONTRIBUTING.md". If they're not willing to do that, do we really want their contribution? No. We do not. They won't learn, they won't come back, they won't do anything substantive. It'll just be up to us who do stick around to deal with the aftermath.

We're not particularly interested in accomodating lazy LLM users.  Our interest is in accomodating maintainers and reviewers, to reduce the burden of low quality, non-compliant contributions from people who haven't taken steps to understand and comply with the policy.  From what we can tell, this change would improve that situation, by making it less likely LLMs would create those extractive contributions in the first place.
