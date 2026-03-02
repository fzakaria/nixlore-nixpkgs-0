From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Modular services tracking
Date: Mon, 02 Mar 2026 21:23:49 +0000
Message-ID: <428084.c3986991861@nixpkgs.nixlore.dev>
In-Reply-To: <428084@nixpkgs.nixlore.dev>
References: <428084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428084#issuecomment-3986991861
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd like to write a new RFC first. Although this does stem from RFC 163 among other ideas, that one was rather un-NixOS-like. It needs an overhaul, and it needs more attention drawn to it.

Please let's not waste anymore time with the RFC process. If need be, RFC documents are great, but they don't need to be an "RFC", and instead can be PR'd straight into the relevant codebase. If it needs more eyes, announce it on Discourse and elsewhere. And if it's stuck because people can't agree whether it's good or not, escalate it to the relevant authority, which would be the Nixpkgs core team here.

Yes we need to design things properly and can't just rush everything or else we'll end up pulling another Flake, but the [initial PR](https://github.com/NixOS/nixpkgs/pull/372170) was opened over a year ago, refined multiple times after feedback from various people (including every lib/module system maintainer and other strict reviewers!), and merged after 6 months. It has been seen by hundreds of people judging by the reactions. It definitely did not go under the radar.

At this point I'd really just like to hear more feedback from people using it in practice, so that _if_ there's really any major problems, we can fix them as soon as possible. I'm ready for it, and I believe @roberth is too!
