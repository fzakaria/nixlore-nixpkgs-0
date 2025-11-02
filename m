From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/request-reviews: untangle owner-related bash code
Date: Sun, 02 Nov 2025 00:06:38 +0000
Message-ID: <457503.rc2484017438@nixpkgs.nixlore.dev>
In-Reply-To: <457503.patch.3bef0dcf6588@nixpkgs.nixlore.dev>
References: <457503@nixpkgs.nixlore.dev> <457503.patch.3bef0dcf6588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457503#discussion_r2484017438
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/request-reviews/request-code-owner-reviews.sh b/ci/request-reviews/request-code-owner-reviews.sh

In `workflows/reviewers: request owners and maintainers at once`:

This file should probably be renamed, now that it doesn't _actually_ request reviews anymore.
