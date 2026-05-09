From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] honggfuzz: 2.6 -> 2.6-unstable-2026-04-13
Date: Sat, 09 May 2026 13:01:41 +0000
Message-ID: <518179.r4257808098@nixpkgs.nixlore.dev>
In-Reply-To: <518179@nixpkgs.nixlore.dev>
References: <518179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518179#pullrequestreview-4257808098
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that the package builds
- Verified basic functionality of the `honggfuzz` and `hfuzz-gcc` binaries
- Verified that the update script manages to correctly update from https://github.com/google/honggfuzz/commit/de82cde506c4f2efa7d00d993eaf0a559ecb790f to https://github.com/google/honggfuzz/commit/48790f7b18f30ba4a95272ea290b720662ed56c9 (the latest commit at the time of writing)

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>
