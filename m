From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: disable filesystem tests that fail on ZFS systems
Date: Sun, 20 Sep 2026 16:17:02 +0000
Message-ID: <565182.c5751011293@nixpkgs.nixlore.dev>
In-Reply-To: <565182@nixpkgs.nixlore.dev>
References: <565182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565182#issuecomment-5751011293
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your review.

> If this is relevant to them, they're clearly building Git themselves anyway, so there's no benefit to changing Nixpkgs' own packaging for everyone else too.

This is something I encountered while working on #371092 after I switched to a ZFS system. I assume I'm not the only one working on nixpkgs patches that cause mass rebuilds on a ZFS system so I wrote this PR to unblock that quickly. If this solution isn't preferred I can instead open a bug report.
