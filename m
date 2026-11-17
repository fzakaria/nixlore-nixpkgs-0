From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: fix AOTAutograd input-mutation aliasing
Date: Tue, 17 Nov 2026 23:10:10 +0000
Message-ID: <582373.c6963701710@nixpkgs.nixlore.dev>
In-Reply-To: <582373@nixpkgs.nixlore.dev>
References: <582373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582373#issuecomment-6963701710
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing: torch on master is now 2.15.0 (10379d5d66ff), which already includes the upstream fix (https://github.com/pytorch/pytorch/commit/acae41d5977f889dddf3a7b1b111bd2c9e1a99b3 is an ancestor of v2.15.0), so this patch is no longer needed.
