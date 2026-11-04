From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: ban most LLM prose
Date: Wed, 04 Nov 2026 09:10:37 +0000
Message-ID: <581542.c6627072941@nixpkgs.nixlore.dev>
In-Reply-To: <581542@nixpkgs.nixlore.dev>
References: <581542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581542#issuecomment-6627072941
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The difference between these tools is that Vim and Nix don't allow a person to get away with thinking less about the work.

>  I'd say NixOS is technology that allows a person to get away with thinking less about particular problems of system administration.

You're missing the point here. When somebody submits a PR, we don't need them to be experts in everything that happens under the hood of NixOS. We (the reviewers) need to be able to discern how well they understand what they've submitted. LLM's enable people who have spent no time trying to understand submit PR's. Using NixOS/Vim/whatever does not write your PR's for you. LLM's do. 

Being lazy is good, it forces people to come up with clever ways to reduce toil. Using an LLM is just getting something else to do the work for you. 

> Disclosure is better than trying to force people into concealment or avoidance. Let's find ways to [reduce toil](https://nixos.org/governance/#community-values-automation).

I'm so tired of this argument. Even if people were to properly label their rampant code generation, it wouldn't reduce toil that LLM's create for the average reviewer.  All these '10x engineers' have learned, push first, unblock development, fail forward, etc. They don't read `README`'s anymore. They don't care about LLM prose, because they don't read it. 

When I review, i use a big filter, among others to filter out the LLM-assisted PR's. At least half of the PR's i review are still LLM generated in some capacity. These people are not 'forced into concealment or avoidance', they just couldn't be bothered to read the rules. 

I'm not saying all LLM users do this. I'm saying LLM's enable vibe-coders to disproportionately spam nonsense PR's. No amount of labeling will fix this. 

> But the unscrupulous LLM users don't bear this burden. The reviewers bear it
