From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts/haskell/hydra-report: speed up with --no-instantiate
Date: Fri, 12 Sep 2025 07:28:04 +0000
Message-ID: <439495.c3284099576@nixpkgs.nixlore.dev>
In-Reply-To: <439495@nixpkgs.nixlore.dev>
References: <439495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439495#issuecomment-3284099576
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Experimenting with `--workers` could be interesting, but could also be a minimal win for a lot of redundant work… Also wonder how much it would help in GHA containers.

Usually pays off. A lot of evaluation also blocks on daemon operations.
