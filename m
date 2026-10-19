From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libarchive: 3.8.9 -> 3.8.10
Date: Mon, 19 Oct 2026 17:32:25 +0000
Message-ID: <574213.c6273244837@nixpkgs.nixlore.dev>
In-Reply-To: <574213@nixpkgs.nixlore.dev>
References: <574213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574213#issuecomment-6273244837
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From side-channels (no privileged information), there would be *at least, maybe* the following GHSAs, if they get published:

 - GHSA-92q9-j8h4-5rqj → https://redirect.github.com/libarchive/libarchive/pull/3526
 - GHSA-w5q4-qm9c-46p2 → https://redirect.github.com/libarchive/libarchive/pull/3596

Both PRs' merge commits having been cherry-picked into 3.8.10.

The same approach found 4 unpublished GHSAs for `v3.8.8`, and 2 for `v3.8.9`. Both releases like this one, not detailing the security changes.
