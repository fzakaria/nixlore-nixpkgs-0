From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luci-go: drop
Date: Tue, 02 Sep 2025 07:59:07 +0000
Message-ID: <437435.c3244224351@nixpkgs.nixlore.dev>
In-Reply-To: <437435@nixpkgs.nixlore.dev>
References: <437435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437435#issuecomment-3244224351
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since Luci is unused, this can go through. If in the future the issue of source provenance in the dependents that current vendor Luci is deemed important enough, it can always be re-added.

I see. But how exactly do you expect packagers to find the previous work if it's hidden in the git history and closed PRs? The more likely scenario is that they'll think they'll have to start from scratch, lessening the chance that a source build is considered feasible. This might be just another step on `nixpkgs`'s road towards being a database of online binary blobs to stick together.
