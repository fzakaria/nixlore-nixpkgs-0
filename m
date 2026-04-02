From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yb: 0.1.0 -> 0.4.2, rewrite in Rust
Date: Thu, 02 Apr 2026 01:46:58 +0000
Message-ID: <504327.r4047914344@nixpkgs.nixlore.dev>
In-Reply-To: <504327@nixpkgs.nixlore.dev>
References: <504327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504327#pullrequestreview-4047914344
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

While there are some tests for packages without a module in `nixos/tests` like aaaaxy, breitbandmessung and vscodium, there also seem to be inlined vm tests in packages like pulsemeter or lychee.
The contributing docs also don't say anything specific about vm tests for packages without a module, at least not as far as I can find.

Reviewed-by: quantenzitrone <quantenzitrone@users.noreply.github.com>
