From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mocket: 3.13.4 -> 3.13.10
Date: Sat, 19 Jul 2025 02:34:12 +0000
Message-ID: <426449.r3035082527@nixpkgs.nixlore.dev>
In-Reply-To: <426449@nixpkgs.nixlore.dev>
References: <426449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426449#pullrequestreview-3035082527
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The build seems to infinite-loop on Darwin regardless of sandboxing settings:

- https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/16382800947 (sandbox = true)
- https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/16382893095 (sandbox = relaxed)
- https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/16382894171 (sandbox = false)
