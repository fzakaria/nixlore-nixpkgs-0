From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/{fail2ban,prometheus-exporter/fail2ban}: use group for socket permissions + various fixes
Date: Thu, 27 Aug 2026 17:38:32 +0000
Message-ID: <556710.r5043679649@nixpkgs.nixlore.dev>
In-Reply-To: <556710@nixpkgs.nixlore.dev>
References: <556710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556710#pullrequestreview-5043679649
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Commit-by-commit review. Haven't tested this, but I like the test coverage improvements and the fact that this is now possible to begin with. Call my comments nitpicks, but I care about the security of (tooling interacting with) a security tool (anti-DoS, whatever you want to call it). Thanks for the heavy lifting though.
