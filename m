From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: 1.9.0 -> 1.9.1
Date: Sat, 12 Sep 2026 19:41:41 +0000
Message-ID: <562613.r5187757816@nixpkgs.nixlore.dev>
In-Reply-To: <562613@nixpkgs.nixlore.dev>
References: <562613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562613#pullrequestreview-5187757816
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I ran the tests locally on x86-64.  I backported manually to 26.05, deployed to an aarch64 server, and everything seems to be working fine.

Changes look good (and Github isn't letting me "resolve" the above threads).

I'm not thrilled by how many changes we had to make in this patch-level version bump, but that's what upstream did, so it's out of our hands.

@Limosine Thank you for the PR and all the revisions!

Reviewed-by: scvalex <scvalex@users.noreply.github.com>
