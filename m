From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.types-deprecated: 1.3.1.20251101 -> 1.3.1.20260520
Date: Thu, 11 Jun 2026 06:48:16 +0000
Message-ID: <530505.r4474371295@nixpkgs.nixlore.dev>
In-Reply-To: <530505@nixpkgs.nixlore.dev>
References: <530505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530505#pullrequestreview-4474371295
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

swh-export and fittrackee are failing to build on hydra and error message seems no change.
- https://hydra.nixos.org/build/330775613
- https://hydra.nixos.org/build/331423541

But calibre-web recently queued, and before that point was success.

I ran nixpkgs-review-gha's build job for calibre-web against master.
- https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27328408712
which seems to have failed for the same reason. Approve.

Reviewed-by: applePrincess <applePrincess@users.noreply.github.com>
