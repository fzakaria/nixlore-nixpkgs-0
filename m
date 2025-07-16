From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.neo: 0.14.1 -> 0.14.2
Date: Wed, 16 Jul 2025 18:46:31 +0000
Message-ID: <425662.r3026398494@nixpkgs.nixlore.dev>
In-Reply-To: <425662@nixpkgs.nixlore.dev>
References: <425662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425662#pullrequestreview-3026398494
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, although we should bump or drop `disabled = pythonOlder "3.8"` - (upstream is still supporting 3.9 although of course no reason for us to do so).

Reviewed-by: bcdarwin <bcdarwin@users.noreply.github.com>
