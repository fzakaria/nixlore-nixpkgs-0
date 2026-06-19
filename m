From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cdemu: update and backport auto updater
Date: Fri, 19 Jun 2026 01:48:23 +0000
Message-ID: <533156.c4747664845@nixpkgs.nixlore.dev>
In-Reply-To: <533156@nixpkgs.nixlore.dev>
References: <533156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533156#issuecomment-4747664845
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like `highscore` breaks on aarch64.

looks like a random source hash change, in a highscore dependency: https://github.com/keenanweaver/nixpkgs-review-gha/actions/runs/27799244483/job/82265774727#step:6:1226
