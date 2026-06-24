From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sse-starlette: add missing dependency, fix cross
Date: Wed, 24 Jun 2026 22:05:44 +0000
Message-ID: <533476.r4566318370@nixpkgs.nixlore.dev>
In-Reply-To: <533476@nixpkgs.nixlore.dev>
References: <533476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533476#pullrequestreview-4566318370
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Verified `dependencies` against https://github.com/sysid/sse-starlette/blob/v3.2.0/pyproject.toml#L24-L27
- Verified that all of `{pkgsCross.aarch64-multiplatform.,}python3Packages.sse-starlette` build on `x86_64-linux`
- Verified that `python3Packages.sse-starlette` can be imported at runtime via `nix-shell -I nixpkgs=. -p 'python3.withPackages (ps: [ ps.sse-starlette ])'` → `python -c "import sse_starlette"`

Reviewed-by: thunze <thunze@users.noreply.github.com>
