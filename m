From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ghostty
Date: Thu, 25 Sep 2025 14:19:05 +0000
Message-ID: <445326.c3334402458@nixpkgs.nixlore.dev>
In-Reply-To: <445326@nixpkgs.nixlore.dev>
References: <445326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445326#issuecomment-3334402458
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The closest "issue" on our side is ghostty-org/ghostty#8676, but it remains as a discussion as it's not exactly a Ghostty bug per se but a more general Zig bug (https://github.com/ziglang/zig/issues/25297, https://github.com/ziglang/zig/issues/22867).

I don't think it should be marked as broken as the build does succeed if you don't use more than 32 cores when compiling — I have a 16-core machine and it has never failed to build for me or any of the upstream maintainers *for the entire dev period of Ghostty 1.2* (~6 months) where I *alone* would do dozens of builds per day. If only we could manually specify `NIX_BUILD_CORES` somehow...
