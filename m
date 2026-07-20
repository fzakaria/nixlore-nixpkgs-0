From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: add AGENTS.md and symlink CLAUDE.md
Date: Mon, 20 Jul 2026 13:53:28 +0000
Message-ID: <534657.c5023026290@nixpkgs.nixlore.dev>
In-Reply-To: <534657@nixpkgs.nixlore.dev>
References: <534657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534657#issuecomment-5023026290
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Prologue

I'm not in the pro-LLM-camp, I don't use LLMs on nixpkgs nor do I have intention to, I would not want to review an LLM-generated nixpkgs PR. So don't blindly assume that about me if you respond.

I also don't have a big stake in this discussion since these days I don't review much. I just want to point a few things out.

This PR is about `AGENTS.md`, not LLMs in general. Most people here agree that LLMs do harm in a number of ways which I won't repeat, and right now I'm not adressing those people who disagree or turn a blind eye on this. We've discussed this, we've been over it. The question is whether to add such a file, nothing more, nothing less.

## Signalling vs. technical effect

Yes, adding such a file is a signal, but many people have been vague about what signal they believe it sends. And this is what it depends on.

We can discuss on the technical level what effects such a file will have, and I think most people thinking unemotionally can come to the conclusion that some variants of such a file will increase the probability that LLMs wielded by bad-or-indifferent faith actors will have a smaller impact on the nixpkgs community. This is positive for us, and thus good if it isn't outweighed by the badness of the signal the file brings with it.

### Then

A few months back, having an `AGENTS.md` is a clear sign of a vibe-coded or strongly LLM-assisted project, and thus correlated with poor code quality and less human oversight.

* __No `AGENTS.md` ~ "We're humans and like good code, we don't like LLM."__
* __`AGENTS.md` ~ "YOLO AI RULZ"__

The sentiment expressed by many here is based on still interpreting the presence of a file in this way. I believe this is an outdated view.

### Now

What something means, changes with time.

We've been bashed by LLM PRs since months, it's not getting noticably less, I believe (but I don't have numbers, feel free to correct me). We've adopted a section in the contributor's guideline abouy LLMs, yes, it may evolve with the community. Many OS projects have adopted such a section, and many - both "pro" and "contra" LLM - have adopted an `AGENTS.md` to decrease the probability of slop PRs.

I believe we should & could, too. The _right_ `AGENTS.md` is a probabilistic spam filter.

Not having this file just means that we as a community are so heated in this debate that we can't even move.

* __No `AGENTS.md` ~ "We haven't decided or declared what to do about LLM"__
* __`AGENTS.md` ~ "We have decided and declared how to treat LLM in this community"__

I believe this is net positive.

## Preemptive rebuttals

### But we've already added a section in the contributing guidelines, surely this is enough?

As by experiments performed in https://github.com/NixOS/nixpkgs/pull/534657#issuecomment-4982797048, adding the file still improves, so apparently unfortunately it's not enough.

Remember this is a countermeasure against bad-or-indifferent-faith actors. These don't necessarily read `CONTRIBUTING.md` sufficiently.

Also, obviously anyone not adhering to https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy should face some appropriate measures, no matter whether we have `AGENTS.md` or not.

### I don't believe your interpretation of that file

That's your good choice. But it's not eternal truth. I don't believe your interpretation of that file, either. Time will tell more decisively.

### But I hate LLMs so much I can't stand to see this file in my beloved project

Fair. If this is the feeling that most people here have, we have to protect ourselves and not accept it, even if it has an otherwise slight benefit.

### But this PR has soo many downvotes

Yes. We should close it and open a new one with changes that the community can agree upon. After this discussion is settled more clearly.
