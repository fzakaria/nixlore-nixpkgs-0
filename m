From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icestudio: 0.12-unstable-2025-03-08 -> 0.12-unstable-2025-08-03
Date: Mon, 04 Aug 2025 14:00:48 +0000
Message-ID: <430682.c3150844237@nixpkgs.nixlore.dev>
In-Reply-To: <430682@nixpkgs.nixlore.dev>
References: <430682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430682#issuecomment-3150844237
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `nwjs` dependency only builds on [{i686,x86_64}-linux](https://github.com/NixOS/nixpkgs/blob/5b09dc45f24cf32316283e62aec81ffee3c3e376/pkgs/development/tools/nwjs/default.nix#L157-L160). Perhaps we should set `icestudio`'s `meta.platforms` accordingly.
