From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prefetch-npm-deps: warn about unresolved lockfile deps
Date: Wed, 11 Feb 2026 16:12:28 +0000
Message-ID: <479805.c3885442722@nixpkgs.nixlore.dev>
In-Reply-To: <479805@nixpkgs.nixlore.dev>
References: <479805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479805#issuecomment-3885442722
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the approval. I tested this change with `google-clasp` version 3.1.2 without this patch:

- https://github.com/google/clasp/pull/1112

Which was used here:

- https://github.com/NixOS/nixpkgs/pull/479708

Disclaimer: I used a LLM to perform this change. I hope :crossed_fingers: that unlike with #488109 (which was reverted in #489414 ), this won't break anything - the npm hashes should stay the same. This change should be much safer though, as it doesn't modify any file - it only processes the lock files a bit differently.
