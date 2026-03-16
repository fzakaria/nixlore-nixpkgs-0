From: "sedlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux kernel: zram / zswap module should default to upstream default algorithm
Date: Mon, 16 Mar 2026 06:50:21 +0000
Message-ID: <499759.c4065466354@nixpkgs.nixlore.dev>
In-Reply-To: <499759@nixpkgs.nixlore.dev>
References: <499759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499759#issuecomment-4065466354
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes.  See https://www.reddit.com/r/Fedora/comments/mzun99/new_zram_tuning_benchmarks/ (and charts)

zstd has the worst latency and throughput.  I do not think it should be a general default for most systems and workloads.
