From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] salt: 3007.11 -> 3007.12
Date: Wed, 18 Feb 2026 05:28:43 +0000
Message-ID: <489311.r3817827007@nixpkgs.nixlore.dev>
In-Reply-To: <489311@nixpkgs.nixlore.dev>
References: <489311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489311#pullrequestreview-3817827007
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems to build fine.
No security issues fixed in this release (the release notes mention an openssl CVE but we use our own version of it, so should be irrelevant). Let’s still backport this to make future security backports easier.

@NixOS/nixpkgs-merge-bot merge

Reviewed-by: Flakebi <Flakebi@users.noreply.github.com>
