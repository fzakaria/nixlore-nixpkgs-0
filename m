From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.11] nss_latest: 3.124 -> 3.125; firefox: 151.0.4 -> 152.0; 140.11.0esr -> 140.12.0esr
Date: Tue, 16 Jun 2026 04:22:00 +0000
Message-ID: <532035.c4714958692@nixpkgs.nixlore.dev>
In-Reply-To: <532035@nixpkgs.nixlore.dev>
References: <532035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532035#issuecomment-4714958692
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I propose to revert the offending patch that required the new SDK because it won't introduce a regression and save us some headache from upgrading apple-sdk_26 in this near-EOL branch: https://github.com/NixOS/nixpkgs/pull/532182 (the PR is comprised of patches from this branch + one revert patch stacked so that it applies before the bump to 152).
