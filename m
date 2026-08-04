From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyatspi: 2.58.1 -> 2.58.2
Date: Tue, 04 Aug 2026 18:21:21 +0000
Message-ID: <548399.r4857651229@nixpkgs.nixlore.dev>
In-Reply-To: <548399@nixpkgs.nixlore.dev>
References: <548399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548399#pullrequestreview-4857651229
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that all of `python3{13,14}Packages.pyatspi` build on `x86_64-linux`
- Verified that `accerciser` and `onboard` (reverse dependencies) build on `x86_64-linux`
- Verified basic functionality of `accerciser` on `x86_64-linux`... somewhat: It shows errors in the GUI and leaves a pretty broken impression, but nothing that wouldn't also be present on `master` FWICT. And the upstream diff is small enough to effectively rule out regressions.
- Verified basic functionality of `onboard` on `x86_64-linux`

Reviewed-by: thunze <thunze@users.noreply.github.com>
