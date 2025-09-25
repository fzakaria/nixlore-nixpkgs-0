From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ghostty
Date: Thu, 25 Sep 2025 14:43:42 +0000
Message-ID: <445326.c3334527103@nixpkgs.nixlore.dev>
In-Reply-To: <445326@nixpkgs.nixlore.dev>
References: <445326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445326#issuecomment-3334527103
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly it seems that the Zig hook never specifies the `-j` flag respective to `NIX_BUILD_CORES`. Smells like a bug. Might as well add it ourselves then
