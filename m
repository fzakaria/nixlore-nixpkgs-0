From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl{,_4_2,_4_3}: back-apply security patch
Date: Tue, 24 Nov 2026 08:57:05 +0000
Message-ID: <592173.c7126766672@nixpkgs.nixlore.dev>
In-Reply-To: <592173@nixpkgs.nixlore.dev>
References: <592173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592173#issuecomment-7126766672
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not update _4_3 to 4.3.5?

I wanted to make the minimal change possible to get the security fix, and there wasn't an obvious need to upgrade _4_3.

> Is there a reason why nixpkgs master doesn't apply this patch to 4.3?

Putting this patch into 4.3 on nixpkgs-unstable is #592166. **Edit** I expect it'll need another backport for nixos-26.11.

> Also, the rebuild amount seems OK to target staging-nixos-26.05, if you'd like to get it into channels faster than via staging-26.05 (which may take a couple weeks). EDIT: splitting these two might help further, as changes to the non-default version can probably go to release-26.05 directly.

I considered splitting this into two PRs, but since more-or-less everything seems to use 4.3, I didn't think there was a great deal of value, while it'd mean even more PRs to merge. I'm happy to do that if you'd prefer, though!

**Edit** I've switched to  targeting staging-nixos-26.05. I confess I don't have a great sense of when it's appropriate to target which staging branch, only when to target a staging branch over the main branch…
