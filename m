From: "steven-michaud" <steven-michaud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: 144.0 crashes on page load in `nsPNGEncoder::ConvertHostARGBRow` when favicons are enabled when official Homebrew builds unaffected on macOS 26 aarch64-darwin
Date: Wed, 12 Nov 2025 16:05:36 +0000
Message-ID: <453372.c3522699956@nixpkgs.nixlore.dev>
In-Reply-To: <453372@nixpkgs.nixlore.dev>
References: <453372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453372#issuecomment-3522699956
X-GitHub-Login: steven-michaud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The [llvm-project](https://github.com/llvm/llvm-project) is going to [back out the copy propagation optimization](https://github.com/llvm/llvm-project/pull/167336) that caused these crashes. I'll test it once the patch reaches the `release/21.x` branch.

This just [landed on the `release/21.x` branch](https://github.com/llvm/llvm-project/pull/167526). I tested with it and had no problems. If I understand correctly, the first release containing this patch will be `21.1.6`. Given the frequency of past releases, it should come out in a few weeks.
