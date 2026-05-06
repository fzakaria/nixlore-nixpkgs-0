From: "rgoldberg" <rgoldberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.11]: mas: 2.2.2 -> 6.0.1
Date: Wed, 06 May 2026 13:55:46 +0000
Message-ID: <509715.c4388783240@nixpkgs.nixlore.dev>
In-Reply-To: <509715@nixpkgs.nixlore.dev>
References: <509715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509715#issuecomment-4388783240
X-GitHub-Login: rgoldberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tiferrei Thanks. I've subscribed to that PR. If you need me for any issue or PR, or if you think I should subscribe to any (I've already subscribed to a few of them), feel free to mention me.

If you have any problems with, or questions about, mas feel free to open up mas issues (questions could also be in non-mas venues).

mas 7.0.0+ supports JSON output for many commands via `--json`, which is better for integration. If you want scripts to work with pre & post 7.0.0, though, you can't use the JSON output.

7.0.0 requires macOS 13+, as do all versions starting with 5.0.0, from late December 2025.
