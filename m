From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: ban most LLM prose
Date: Tue, 03 Nov 2026 18:21:32 +0000
Message-ID: <581542.r5757411305@nixpkgs.nixlore.dev>
In-Reply-To: <581542@nixpkgs.nixlore.dev>
References: <581542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581542#pullrequestreview-5757411305
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should do this. 

My core objection is that it makes no attempt to solve the problem: LLM prose can be good *if we tell it what we want*. I've experienced that in my work outside of Nixpkgs. It's eminently re-directable. If we need a better why, say what a better why looks like. If we need shorter commit messages that don't just narrate the diff, say that's what we want. There's a lot of great suggestions in this thread that gesture at what better could look like. And the upgrade in model ability means that the absolute gunk that (say) Opus 4.8 spit has very little overlap with what (say) Opus 5.5 is able to generate.

Instead, this bans the prose, says it's OK if you're Chinese or Italian or whatever, and gives no further helpful guidance for English LLM users. I think it's the absolute wrong way to go to improve the quality of prose in Nixpkgs.
