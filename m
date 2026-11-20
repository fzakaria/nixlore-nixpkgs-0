From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cacert: Split blocklist option into `caCertificateBlocklistFailOnNonMatching` and `caCertificateBlocklistIgnoreNonMatching`
Date: Fri, 20 Nov 2026 14:26:34 +0000
Message-ID: <581985.c7042014910@nixpkgs.nixlore.dev>
In-Reply-To: <581985@nixpkgs.nixlore.dev>
References: <581985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581985#issuecomment-7042014910
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for not replying earlier, thanks for paging me!

So, long story short I think my first question could've been reduced to "why bother blocking CAs yourself if nixpkgs does it already for you at all?", coming back with a fresh mind I see at least two reasons for this:

* https://emudhra.we-have-a-problem.com/#linux tells you to (I didn't know this before-hand)
* You might be blocked by a build failure _right now_, but one of the next subsequent channel bumps is fine again.

Now, I didn't intend to argue against this, but I was mostly wondering if the docs should say something along the lines of "Use caCertificateBlocklistFailOnNonMatching unless you know what you're doing" given I considered the case you ran into rather unlikely.

Looking back at this (including the additional information about the recommendation to ignore on we-have-a-problem.com) I think the way you present both options in the docs is fine, so nothing to address here from my side.
