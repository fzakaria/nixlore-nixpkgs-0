From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING.md: establish initial automation/AI/LLM policy
Date: Tue, 11 Aug 2026 10:17:10 +0000
Message-ID: <514587.c5251853756@nixpkgs.nixlore.dev>
In-Reply-To: <514587@nixpkgs.nixlore.dev>
References: <514587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514587#issuecomment-5251853756
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here, I believe, is an interesting step somewhere in the right direction: https://github.com/hawkw/mycelium/commit/b77e854bcbbe7c64f644e4c6ceeaebb74c80c79a. It might not seem that way, especially in terms of managing people's feelings and emotions, but only at the first glance.

TLDR:

1. The obvious part is that this presumably makes the non-ai-friendly maintainers happy: this
   1. creates (some will argue, "restores") an incentive for quality and critical thinking, an incentive to evaluate and post-edit submissions by hand; more fundamentally, this turns the contributor-LLM relationship into an adversarial one, giving the contributor an extra reason to doubt the LLM; in fact, this might make the submission process "self-adversarial" again, perhaps to the point that the resulting contribution could be said to have been _authored_ by the contributor instead of just output by the tool;
   2. this incentivizes the contributor to ask themselves "will this make sense to the reviewer" and "will other people accept this, trust this?" instead of thinking just about the artifact;
   3. and, finally, this offers the escape hatch of "Nobody ain't got no time for this slopper with cheese, click 'Close Pull Request'".
4. One might fear this would create more opportunities for abuse and for accidentally hurting people's feelings, but, leaving the very questionable premise that anyone here is interested in abuse aside, I believe it's quite the opposite:
   1. PRs can be closed (and reopened) quickly without the added emotional labour, without the weeks of expectation and uncertainty.
   3. The contributor gets a trump card of "[it's not me], it was a slopper", which removes virtually any shame and blame from a rejected contribution.
   5. The reviewers no longer have the perverse incentive to drown PRs they struggle to review in limbo. Instead they can just break the taboo and openly say "well this doesn't make sense [to me], let's zoom out and start the conversation over", without fearing for the contributor's feelings (cf. (II) the "trump card").
4. If we anticipate newcomers to use LLMs for their first submissions more frequently, this:
   1. explicitly lets them use whatever tools they might to express their ideas and build PoCs/demos,
   3. avoids setting up the expectation that just any contribution will be merged,
   4. (re-)creates the incentive to give feedback and help people onboard in the project, build relationships in the community.

Call it a "proof is in the pudding" policy.
