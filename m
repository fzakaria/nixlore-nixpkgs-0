From: "steven-michaud" <steven-michaud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: 144.0 crashes on page load in `nsPNGEncoder::ConvertHostARGBRow` when favicons are enabled when official Homebrew builds unaffected on macOS 26 aarch64-darwin
Date: Fri, 07 Nov 2025 00:10:52 +0000
Message-ID: <453372.c3499916258@nixpkgs.nixlore.dev>
In-Reply-To: <453372@nixpkgs.nixlore.dev>
References: <453372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453372#issuecomment-3499916258
X-GitHub-Login: steven-michaud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've opened [an issue at the LLVM project](https://github.com/llvm/llvm-project/issues/166870) to show how LLVM 21 copy propagation causes this bug's crashes.
