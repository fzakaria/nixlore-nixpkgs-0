From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "maintainers: init kaynetik"
Date: Fri, 10 Apr 2026 10:41:42 +0000
Message-ID: <508528.c4222920860@nixpkgs.nixlore.dev>
In-Reply-To: <508528@nixpkgs.nixlore.dev>
References: <508528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508528#issuecomment-4222920860
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello all,

I merged the initial PR myself and wanted to add a few clarifications.

1. > I believe this was merged without proper consideration from existing maintainers

   This was not a lack of consideration for existing maintainers, **at all**. My understanding was that this kind of PR was generally seen as welcome, and I was not aware of an expectation that existing maintainers had to explicitly give their green light before such additions could be merged.

   In any case, this point is now clear to me.

2. > Notably, adding someone to meta.maintainers is not risk-free

   That is true, although this is also true in general for anyone listed in `meta.maintainers`. What I had not understood here is that, in this specific context, the concern is not only theoretical but also tied to the practical consequences of being added there, including the merge-bot implications you mentioned.

   I do not deny that there is some risk here, but I also think it should be kept in proportion.

3. More generally, if there is an established rule or documented guidance that blanket maintainer additions should only be done case by case and with prior agreement from existing maintainers, I would be happy to have a reference to it. I had already seen similar changes go through in the past without issue, so I did not understand this PR to be crossing a clearly established line.

For me, the important point is to understand whether this is a documented expectation, or instead a stronger norm that has developed over time and that I simply was not aware of.

Lastly, thank you for the prompt and constructive feedback and revert PR.

Cheers.
