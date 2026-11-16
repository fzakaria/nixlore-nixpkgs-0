From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "CONTRIBUTING: ban most LLM prose""
Date: Mon, 16 Nov 2026 07:32:56 +0000
Message-ID: <588642.c6910309817@nixpkgs.nixlore.dev>
In-Reply-To: <588642@nixpkgs.nixlore.dev>
References: <588642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588642#issuecomment-6910309817
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This reapply PR does look much better in that respect, but I wonder if we should figure out some better way of doing such changes? **That** might be a really fitting task for the SC.

The current process may or may not be broken; I think if there is a revert war, things are broken, but if this situation stabilizes by our usual bottom-up weak consensus norms, they probably aren't. The currently documented guidelines for committer expectations are [here](https://github.com/NixOS/nixpkgs-committers/blob/main/README.md#committer-responsibilities). I think we can evaluate the merging of both of the earlier PRs by this rubric.

1. You are responsible for what you merge.
    💭 _I don't think either PR merger is trying to duck responsibility._
    1. So is the author.
    1. Since you have the power to correct it, you are often _more_ responsible.
2. You are responsible for how you behave in reviewing code.
    1. You are entrusted with upholding Nixpkgs-wide quality 💭 _Is this relevant?_
    1. You are entrusted with making Nixpkgs a welcoming and inclusive space.
    1. This means you cannot make up a standard and personally enforce it. 💭 _Is this relevant?_
    1. This means you defer to other reviewers if they understand the area better than you. 💭 _Is this relevant?_
3. You are responsible for learning.
    1. If you are given feedback by others, take it to heart, or fight it fairly.
       💭 _Was the feedback given in the first PR taken to heart or fought fairly? I think so. There were clearly differences of opinion remaining, and perhaps the participants could have done a better job of listening to each other. But I think the conclusion that we weren't going to convert any more hearts and minds by this point was not an unreasonable one. I invoke our community value of [stable evolution over stagnation or chaos](https://nixos.org/governance/#community-values-stability) to justify overriding a dissenting minority that isn't directly responsible for the system being changed, without needing to wait for a top-down authority to decide for us._
    1. If you are given feedback by the commit-bit-granters in particular, they will note whether your privilege is at stake.
4. You are responsible for teaching.
    1. Don't just correct, explain.
    1. Don't just :x:, encourage what to do next.
5. Merging your own PRs is **acceptable**.
    1. Don't do so to avoid community discussion.
       💭 _This is clearly at play in the second PR, and the main reason why I approved this one, despite not feeling like I had standing to approve the first one._
    1. Don't do so and break things. Again, you are responsible for what you merge.
6. You have limits. Please honor them and allow for other's efforts to come in, without gating whole areas on yourself and your review.
7. When you do break things, acknowledge your mistake and apologize.
    1. Try to make it better either by changing your behavior in future or by undoing what has been broken.
    💭 _And I **expect** this to be in play in at least one PR, whatever is decided about the outcome. This is part of being responsible for what you merge._
