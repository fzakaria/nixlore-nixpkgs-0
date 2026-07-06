From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zinit: 3.14.0 -> 3.15.0
Date: Mon, 06 Jul 2026 13:03:13 +0000
Message-ID: <538955.r4636089060@nixpkgs.nixlore.dev>
In-Reply-To: <538955@nixpkgs.nixlore.dev>
References: <538955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538955#pullrequestreview-4636089060
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Mostly a hardening release of `zinit`. 

- New: ice argument validation, and `zstyle`-configurable settings (`HOME_DIR/BIN_DIR`).
- Fixes: correct `gh-r` version detection via the GitHub API, .`zi-check-for-git-changes` now runs git fetch first, fixed private-repo SSH URL format, prevented double extraction with `extract'!'`, and trusts archive permissions instead of `file(1)` heuristics in `ziextract`.
- Several quiet-mode (`-q`) dispatch fixes.

--

Tested locally on darwin and linux64.

Reviewed-by: kaynetik <kaynetik@users.noreply.github.com>
