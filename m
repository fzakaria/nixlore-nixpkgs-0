From: "ChickenChunk579" <ChickenChunk579@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usagi: init at 1.3.0
Date: Sun, 16 Aug 2026 22:04:07 +0000
Message-ID: <553332.c5309899579@nixpkgs.nixlore.dev>
In-Reply-To: <553332@nixpkgs.nixlore.dev>
References: <553332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553332#issuecomment-5309899579
X-GitHub-Login: ChickenChunk579
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tomasriveral I fixed the issue with the nixpkgs-review check on aarch64-darwin. I think my sandboxing rules were too low, but after doing a build with full sandboxing I think I caught the issue. Some tests failed trying to test networking. I added some checkFlags and fixed the build.
