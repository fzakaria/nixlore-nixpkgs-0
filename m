From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xsimd: 13.2.0 -> 14.2.0
Date: Sun, 26 Apr 2026 09:35:19 +0000
Message-ID: <472110.c4321735313@nixpkgs.nixlore.dev>
In-Reply-To: <472110@nixpkgs.nixlore.dev>
References: <472110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472110#issuecomment-4321735313
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would we also need to patch [xtensor-stack/xsimd@233b2de](https://github.com/xtensor-stack/xsimd/commit/233b2def085632c5f2b809c30a572aaa5a30de29) to make sure aarch64 test passes in nixpkgs?

The current `fetchpatch` call refers to the merge commit of upstream's https://github.com/xtensor-stack/xsimd/pull/1241 PR which includes the upstream commit https://github.com/xtensor-stack/xsimd/commit/233b2def085632c5f2b809c30a572aaa5a30de29 . Note that I tested the current state of the PR merge upon branch `master`, also on `aarch64-linux` and `aarch64-darwin`.
