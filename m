From: "kugland" <kugland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] puredata: 0.55-2 -> 0.56-5
Date: Mon, 28 Sep 2026 00:25:40 +0000
Message-ID: <567538.c5861234004@nixpkgs.nixlore.dev>
In-Reply-To: <567538@nixpkgs.nixlore.dev>
References: <567538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567538#issuecomment-5861234004
X-GitHub-Login: kugland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: also marked `pd-else` as `broken` in this PR, since `pd-else` 1.0-rc13 fails to build against puredata >= 0.56 (`pdlua.c` calls `glist_findrtext`, which puredata renamed to `glist_getrtext`). The follow-up #3 un-marks it once it bumps `pd-else` to 1.0-rc14, which fixes the build.
