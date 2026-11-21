From: "dnlzro" <dnlzro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mole-cleaner: 1.58.0 -> 1.74.0
Date: Sat, 21 Nov 2026 13:17:46 +0000
Message-ID: <590211.c7063168707@nixpkgs.nixlore.dev>
In-Reply-To: <590211@nixpkgs.nixlore.dev>
References: <590211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590211#issuecomment-7063168707
X-GitHub-Login: dnlzro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for tracking that down! I didn't catch the test failures because I didn't build with the sandbox enabled on my machine (sorry, this is my first-time contributing to `nixpkgs`).

It looks like only two of the three `TestGetDirectorySizeFromDu*` tests fail, so I skipped those two and left the third running. 

I've now checked my work with a sandboxed build on aarch64-darwin, and it builds as expected. Should be good to go now :)
