From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openthread-border-router: init at 0-unstable-2025-06-12
Date: Mon, 13 Apr 2026 08:49:49 +0000
Message-ID: <502388.c4235079886@nixpkgs.nixlore.dev>
In-Reply-To: <502388@nixpkgs.nixlore.dev>
References: <502388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502388#issuecomment-4235079886
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @philipwilk Added an assertion that errors out if `networking.nftables.enable` is true.

I haven't looked into this in depth, but for my part, I've been running OTBR (with this PR and the previous one) and nftables in production for over a year now without any issues to report.
So I think I'll mute the assertion so I can continue using nftables.
