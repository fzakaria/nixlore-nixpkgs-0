From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchgit: take `postCheckout` to allow gathering revision and commit metadata without leaving `.git`
Date: Tue, 09 Dec 2025 18:26:52 +0000
Message-ID: <465497.c3633652850@nixpkgs.nixlore.dev>
In-Reply-To: <465497@nixpkgs.nixlore.dev>
References: <465497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465497#issuecomment-3633652850
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I drop commit 52d3be8305e2 ("nix-prefetch-git: (partial) use if-else instead of and-or (SC2015)") and replace it with commit 172787b4bd68 ("nix-prefetch-git: elaborate the use of shallow-clone || deep-clone"). The implementation does expect failed shallow clone to fall back to deep clone, as the "dumb" Git transfer protocol doesn't support shallow clone.
