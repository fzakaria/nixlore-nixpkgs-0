From: "nix-julia" <nix-julia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xray: 26.9.9 -> 26.10.31
Date: Thu, 22 Oct 2026 22:20:06 +0000
Message-ID: <576986.c6352569293@nixpkgs.nixlore.dev>
In-Reply-To: <576986@nixpkgs.nixlore.dev>
References: <576986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576986#issuecomment-6352569293
X-GitHub-Login: nix-julia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, you’re right—I misunderstood. I thought rebuilding with a newer Go version wouldn’t be sufficient, based on the change in [this PR](https://github.com/XTLS/Xray-core/pull/7212/files#diff-33ef32bf6c23acb95f5902d7097b7a1d5128ca061167ec0716715b0b9eeaa5f6R26), but I see now that it is. Sorry for the confusion, and thanks for clarifying!
