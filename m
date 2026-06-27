From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mlflow: 3.12.0 -> 3.14.0
Date: Sat, 27 Jun 2026 23:22:22 +0000
Message-ID: <532943.c4822874641@nixpkgs.nixlore.dev>
In-Reply-To: <532943@nixpkgs.nixlore.dev>
References: <532943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532943#issuecomment-4822874641
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gquetel I found some small issues when backporting this:
1. You can't appear as a maintainer on these packages until you follow the steps in https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#how-to-become-a-maintainer
2. When you're updating multiple packages, please put each in its own commit. It's not only easier to review and maintain, but it also lets us revert a single package if needed.

I wish you have a long and successful tenure as a maintainer.
