From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ds-store: fix build
Date: Sat, 21 Mar 2026 23:01:38 +0000
Message-ID: <501479.r3987077984@nixpkgs.nixlore.dev>
In-Reply-To: <501479@nixpkgs.nixlore.dev>
References: <501479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501479#pullrequestreview-3987077984
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified that all of `python3{12,13,14}Packages.ds-store` build on `x86_64-linux` (see the nixpkgs-review result for other platforms)
- `$out/bin/ds_store` is broken, but this PR didn't change that, so that's fine
- Having `build-system` / `dependencies` would be neat, but that's non-blocking imo

Thank you!

Reviewed-by: thunze <thunze@users.noreply.github.com>
