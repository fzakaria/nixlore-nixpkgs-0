From: "nix-julia" <nix-julia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xray: 26.9.9 -> 26.10.31
Date: Tue, 03 Nov 2026 14:39:37 +0000
Message-ID: <576986.c6606706908@nixpkgs.nixlore.dev>
In-Reply-To: <576986@nixpkgs.nixlore.dev>
References: <576986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576986#issuecomment-6606706908
X-GitHub-Login: nix-julia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, let’s keep `v2ray-rules-dat` for now. I also updated `v2-rules-dat` in [this PR](https://github.com/NixOS/nixpkgs/pull/582704) to use a symlink instead of installing the files. Please merge it.

Since `xray-rules-dat` releases are kept for only seven days, I’ve also come up with a workaround.
