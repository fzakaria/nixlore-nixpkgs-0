From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.githubkit: 0.14.4 -> 0.16.0, unbreak
Date: Mon, 15 Jun 2026 09:50:46 +0000
Message-ID: <531815.r4496266360@nixpkgs.nixlore.dev>
In-Reply-To: <531815@nixpkgs.nixlore.dev>
References: <531815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531815#pullrequestreview-4496266360
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

nixpkgs-review-gha's pdm is failed because the base commit merging onto is a bit old (before the fixing PR got merged). So I ran nixpkgs-review-gha's build job with your branch merged onto current master (AFTER the PR got merged)
https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27536672378/job/81387778619

Seems to build at least pdm. spoolman I think was not intended to fix in that PR and continues to fail but that's fine.

Reviewed-by: applePrincess <applePrincess@users.noreply.github.com>
