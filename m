From: "mtul0729" <mtul0729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siyuan: 3.8.2 -> 3.8.12
Date: Sat, 14 Nov 2026 04:05:36 +0000
Message-ID: <576868.c6871428790@nixpkgs.nixlore.dev>
In-Reply-To: <576868@nixpkgs.nixlore.dev>
References: <576868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576868#issuecomment-6871428790
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The earlier :x: `aarch64-darwin` result above was a transient fetch failure, not a build or hash problem: the Go FOD died with `write tcp ...:443: write: no buffer space available` while downloading modules from `proxy.golang.org`. Re-running the same commit (`1276a50`) succeeded: [run 43553720466](https://github.com/mtul0729/nixpkgs-review-gha/actions/runs/43553720466) built `siyuan-3.8.10` on aarch64-darwin, so all three supported platforms are now green.
