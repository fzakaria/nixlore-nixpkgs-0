From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bun: 1.3.13 -> 1.4.2 with resolution of downstream package failures
Date: Sat, 05 Sep 2026 10:52:15 +0000
Message-ID: <556047.r5120921500@nixpkgs.nixlore.dev>
In-Reply-To: <556047@nixpkgs.nixlore.dev>
References: <556047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556047#pullrequestreview-5120921500
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm against this change to convertx.

To be clear, I don't think the fact that a downstream dependency being broken should block your PR. But this masks the real issue happening outside of bun, for no good reason other than to make everything green on your PR.

While I can't speak on the merits of your PR itself (I haven't reviewed it), I think it could be merged even though aarch64-linux fails for convertx, since as you've pointed out, it's for an unrelated reason.
