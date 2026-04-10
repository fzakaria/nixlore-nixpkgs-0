From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "maintainers: init kaynetik"
Date: Fri, 10 Apr 2026 12:07:53 +0000
Message-ID: <508528.c4223633114@nixpkgs.nixlore.dev>
In-Reply-To: <508528@nixpkgs.nixlore.dev>
References: <508528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508528#issuecomment-4223633114
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks all for the clarifications. I think the picture is much clearer now, at least for me.

From what @booxter pointed out, there is indeed already documented guidance that, for most packages, non-maintainer committers are expected to wait at least a week before merging changes not endorsed by a package maintainer. It is also true that, in practice, this does not seem to be followed very consistently even by me, especially for bugfix releases and other low-perceived-risk changes.

At the same time, part of my confusion was that I did not understand maintainer-list expansion to be a separately sensitive category with consequences beyond the usual "_someone helps maintain this package_" signal.

For that reason, I did not read this PR as crossing a clearly established special line, but rather as the kind of maintainer addition that is often treated as welcome in practice. So I think the issue here was primarily one of process and review expectations, not of intent.

I also want to be explicit that I do not read this as a statement against @kaynetik personally. As @dramforever clarified, the concern was about the rush in process, not opposition in principle to them being added as maintainer for these packages. I think that distinction is important.

@kaynetik: I would not read this as a negative judgement on you. The discussion seems to be about process and timing, not about your willingness to help or your intentions, you are not still very welcome and absolutely not tainted !!! You also have a great mentor and I am pretty sure you'll both do a great job.

More broadly, I still think it would help to document this case more explicitly. There is documented maintainer-priority guidance, yes, but if maintainer-list expansions are expected to be treated with particular caution because of the additional privileges they unlock, then having that written down explicitly would make this much easier to interpret consistently.

In any case, from my side, I now understand that this class of change should be handled more cautiously and with more time for existing maintainers to weigh in.
