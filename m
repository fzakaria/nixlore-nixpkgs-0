From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etherpad-lite: 2.7.2 -> 3.3.13
Date: Tue, 10 Nov 2026 10:16:58 +0000
Message-ID: <581890.c6764764699@nixpkgs.nixlore.dev>
In-Reply-To: <581890@nixpkgs.nixlore.dev>
References: <581890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581890#issuecomment-6764764699
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you said a week ago. and what happened in that time?

@f2k1de There was a merge conflict and it has only been 3 days since it has been fixed. We are all volunteers here, other parts of our lives take priority. I understand the frustration, I've been there many times, but I've seen way worse cases of "no commiters to merge my PR". Not to dismiss your concerns, clearly nixpkgs has a big committer problem right now, given the number of open PRs only goes up.

> And i'm tbh. a bit worried about removing the knownVulnerabilities flag given the rate of updates they're pushing.

@herbetom Hopefully it calms down once this LLM craze dies down. I think it makes more sense to just keep it up-to-date instead of setting the knownVulnerabilities flag preemptively.
If I put myself on the shoes of the consumer of this package, I would rather the `knownVulnerabilities` flag be used for something that really needs my attention (e.g., security fix cannot be backported so I need to move to `nixos-unstable`) than just being there every release and potentially ignored when it really matters. 

> `etherpad-lite --settings /var/lib/etherpad/config.json` (with existing und correct filled file) works fine for me

@f2k1de You're the package maintainer, so I trust you that it works then. Code changes LGTM, so I'm going to merge now. **Please open a PR for the 3.3.16 security update** (or whatever is latest when you do) and ping me for review/merge

A module and nixos test would indeed be useful, as it makes this much easier to test.
