From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coturn: 4.9.0 -> 4.13.1
Date: Sun, 21 Jun 2026 08:16:59 +0000
Message-ID: <533502.c4761359276@nixpkgs.nixlore.dev>
In-Reply-To: <533502@nixpkgs.nixlore.dev>
References: <533502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533502#issuecomment-4761359276
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue above is solved in newer version of turn-rs (4.1.3 or later). Upstream made release and our r-ryntm bot cought on this #533788. I have manually merged (my fork of your branch) onto turn-rs PR and master and run nixpkgs-review-gha's build job: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27898055261 and looks good.

I think you can 
- include turn-rs update (since 533788 is updating to 4.1.3 while you can update to 4.1.4) and close the other PR or
- wait(?) as the other PR is dependency for this PR.
