From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.11] Allow meta.problems while preventing internal use of certain kinds
Date: Tue, 30 Jun 2026 11:23:36 +0000
Message-ID: <535860.c4842834396@nixpkgs.nixlore.dev>
In-Reply-To: <535860@nixpkgs.nixlore.dev>
References: <535860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535860#issuecomment-4842834396
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> #503391 is the timeline issue,

Thanks for the reminder!

Looks like that issue doesn't seem to reference 25.11 explicitly _anywhere_. :eyes:

It does say:

> 2026-07-02 07:00 		End of life cleanup

but it doesn't list any "affected branches" or explicitly mention bumping "deprecated -> unmaintained".

> we only have backports to two stable releases for ~one month

That's news to me. Is that a policy somewhere or just something you've observed?

My understanding is that all the while 25.11 is "deprecated" (and not "unmaintained") we should a) continue backporting security-related PRs and b) keep CI operational and in-sync with master.

My observations have generally been that a release goes from "deprecated" to "unmaintained" ~3mo after the new stable goes from "beta" to "stable", and at the same time we also bump `oldestSupportedRelease` on master.

---

I'll close this anyway, since it seems unlikely we'll merge it.
