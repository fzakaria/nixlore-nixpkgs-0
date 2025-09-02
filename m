From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts/haskell/hydra-report: speed up with --no-instantiate
Date: Tue, 02 Sep 2025 13:29:30 +0000
Message-ID: <439495.r3176582208@nixpkgs.nixlore.dev>
In-Reply-To: <439495@nixpkgs.nixlore.dev>
References: <439495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439495#pullrequestreview-3176582208
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Experimenting with `--workers` could be interesting, but could also be a minimal win for a lot of redundant work… Also wonder how much it would help in GHA containers.

Reviewed-by: sternenseemann <sternenseemann@users.noreply.github.com>
