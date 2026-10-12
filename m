From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.angr: unbreak and fix dependencies
Date: Mon, 12 Oct 2026 17:40:19 +0000
Message-ID: <573135.c6129447120@nixpkgs.nixlore.dev>
In-Reply-To: <573135@nixpkgs.nixlore.dev>
References: <573135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573135#issuecomment-6129447120
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay so the nixpkgs-review failed after hitting the 6 hour limit:
https://github.com/Letgamer/nixpkgs-review-gha/actions/runs/38233323081
But the aarch64-darwin run finished!
These are the results:
https://github.com/Letgamer/nixpkgs-review-gha/actions/runs/38233323081/artifacts/11746973477
Essentially only angrop and angrcli failed, but they also fail on master so we should be in the clear. I will fix these two after this PR is merged
