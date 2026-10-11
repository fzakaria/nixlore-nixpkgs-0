From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/tests: implement X11 for nspawn; nixos/tests/firefox*: migrate to nspawn
Date: Sun, 11 Oct 2026 22:31:13 +0000
Message-ID: <543078.r5485312907@nixpkgs.nixlore.dev>
In-Reply-To: <543078@nixpkgs.nixlore.dev>
References: <543078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543078#pullrequestreview-5485312907
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eh, forgot to write an overall summary. The test-driver side looks pretty good, my comments are minor, so I'd say we can merge very soon.

@mweinelt signaled that he'd like to look at the Firefox changes btw.

---

Finally, one general piece of feedback, that I won't enforce on this PR: LLMs sometimes fail to produce appropriate amounts of text for the target audience. For instance, introducing methods in the base-class for things that are supported in both nspawn & qemu is trivial and doesn't need two blocks of explanation.

But as I've said, this isn't a request for change and more a general feedback.
