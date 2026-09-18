From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libation: 14.2.0 -> 14.2.2
Date: Fri, 18 Sep 2026 14:38:10 +0000
Message-ID: <564071.c5731587324@nixpkgs.nixlore.dev>
In-Reply-To: <564071@nixpkgs.nixlore.dev>
References: <564071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564071#issuecomment-5731587324
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tgarea hey! this is the least fun part. Because neither you nor I are nix committers (I'm just a maintainer on the package) we must wait for a nix committer to merge. If you have not gotten traction after a week, you can post the PR to the [#review-requests:nixos.org](https://matrix.to/#/#review-requests:nixos.org) channel (but only after a week!).

PRs that are created by bots or committers will have a merge-bot-eligible label on them, at which point a maintainer can add a comment of `@nixos/nixpkgs-merge-bot merge` to kick off the CI to merge the PR.

If your local setup is broken/needs this PR you can use an [overlay](https://nixos.org/manual/nixpkgs/stable/#chap-overlays) until nixpkgs is updated.

Once the PR is merged you can use https://nixpk.gs/pr-tracker.html to track which channels it has made its way into.
