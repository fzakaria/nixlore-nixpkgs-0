From: "L-Trump" <L-Trump@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snipaste: 2.10.8 -> 2.11.3, add macOS support
Date: Wed, 24 Jun 2026 06:59:14 +0000
Message-ID: <533819.r4559302151@nixpkgs.nixlore.dev>
In-Reply-To: <533819@nixpkgs.nixlore.dev>
References: <533819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533819#pullrequestreview-4559302151
X-GitHub-Login: L-Trump
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please split the version update and the macOS support addition into two separate commits to make the changes easier to manage. Also, for further fixes, please use `git rebase` so that the git tree stays clean. See https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions
