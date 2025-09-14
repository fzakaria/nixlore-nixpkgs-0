From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: monado: segfault on startup
Date: Sun, 14 Sep 2025 10:18:45 +0000
Message-ID: <439075.c3289420921@nixpkgs.nixlore.dev>
In-Reply-To: <439075@nixpkgs.nixlore.dev>
References: <439075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439075#issuecomment-3289420921
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is true, but I assume it is broken right now either way, as Monado segfaults on startup. I personally could not figure out why we suddenly have a segfault here. Perhaps we could override opencv just for monado to fix this. Alternatively we could revert https://github.com/NixOS/nixpkgs/pull/419335 (by @ConnorBaker, merged by @philiptaron)
