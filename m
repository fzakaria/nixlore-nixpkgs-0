From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wibo: 0.6.14 -> 0.7.0
Date: Tue, 29 Sep 2026 14:10:26 +0000
Message-ID: <434120.c5892006209@nixpkgs.nixlore.dev>
In-Reply-To: <434120@nixpkgs.nixlore.dev>
References: <434120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434120#issuecomment-5892006209
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marcin-serwin Apologies for ghosting you on this, let me explain, if you're still willing to review.

I'm blocked from upgrading my projects beyond v0.7.0 due to https://github.com/decompals/wibo/issues/104, which in hindsight appears to be a classic stat storm issue.

In practice, I've been pinning via vendoring wibo's package expression as needed, which is not a big deal as it's quite simple and quick to build. That being said, I think it would be nice to let v0.7.0 hit nixpkgs master, if only briefly enough to get it into the cache. That way other Nix users can pin to this known-good rev, as they are also likely to be affected by the stat storms.

Following that, I'm happy to upgrade beyond v0.7.0 and keep the rolling package up-to-date. Does that sound reasonable to you?
