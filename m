From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] matrix-tuwunel: 1.8.3 -> 1.9.0
Date: Mon, 24 Aug 2026 07:35:03 +0000
Message-ID: <555955.r5005478412@nixpkgs.nixlore.dev>
In-Reply-To: <555955@nixpkgs.nixlore.dev>
References: <555955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555955#pullrequestreview-5005478412
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes look good.

I deployed this to my aarch64 machine, the server started fine, and everything seems to be in order.

The only question here is if this version bump should be backported.  The core problem is that tuwunel doesn't have an ESR branch, only the latest release gets security fixes, and there are semi-regular security problems.  So, we have to keep moving forward.

Reviewed-by: scvalex <scvalex@users.noreply.github.com>
