From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.fireworks-ai: 0.19.20 -> 1.2.0.alpha.71
Date: Thu, 11 Jun 2026 02:31:04 +0000
Message-ID: <530131.c4676648529@nixpkgs.nixlore.dev>
In-Reply-To: <530131@nixpkgs.nixlore.dev>
References: <530131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530131#issuecomment-4676648529
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is atop current master and immediately after a garbage collect, so both versions should be built.

It seems as if those packages build fine, checked using nixpkg-review-gha's build job for those 4 packages. I rebased your branch onto current master (pushed to bump-firework-ai branch in my fork). 

https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27318842839/job/80705302546

I am going to run nixpkgs-review-gha review one more time.
