From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "rust: 1.97.1 -> 1.98.0"
Date: Thu, 27 Aug 2026 09:18:50 +0000
Message-ID: <556706.r5039176657@nixpkgs.nixlore.dev>
In-Reply-To: <556706@nixpkgs.nixlore.dev>
References: <556706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556706#pullrequestreview-5039176657
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Change is, unsurprisingly, fine, given it's just a revert of the previous commit.

I do wonder whether it'd be worth still providing 1.98 as `rust_1_98` and `rustPackages_1_98` in `all-packages.nix` while leaving the defaults at 1.97, but I don't think that should block fixing this problem.

Reviewed-by: me-and <me-and@users.noreply.github.com>
