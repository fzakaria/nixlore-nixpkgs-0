From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.orbax-checkpoint: 0.11.30 -> 0.11.33
Date: Fri, 13 Mar 2026 17:50:37 +0000
Message-ID: <499410.r3945945345@nixpkgs.nixlore.dev>
In-Reply-To: <499410@nixpkgs.nixlore.dev>
References: <499410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499410#pullrequestreview-3945945345
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Upstream diff: https://github.com/google/orbax/compare/v0.11.30...v0.11.33

- PR diff LGTM
- nest-asyncio could probably be removed from `dependencies` (see the upstream `pyproject.toml` diff), but that's non-blocking imo
- Verified that both `python3{13,14}Packages.orbax-checkpoint` build successfully on `x86_64-linux`
- distrax and unsloth-zoo both fail to build on `master` on `x86_64-linux`, so these nixpkgs-review build failures should not be a problem

Thank you!

Reviewed-by: thunze <thunze@users.noreply.github.com>
