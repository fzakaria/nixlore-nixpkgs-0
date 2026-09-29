From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] relibc: init
Date: Tue, 29 Sep 2026 16:41:14 +0000
Message-ID: <475237.c5894547589@nixpkgs.nixlore.dev>
In-Reply-To: <475237@nixpkgs.nixlore.dev>
References: <475237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475237#issuecomment-5894547589
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's [experimental](https://gitlab.redox-os.org/redox-os/llvm-project/-/merge_requests/5) LLVM (clang) support in redox in LLVM redox fork.

I’m aware of the experimental LLVM/Clang support in the LLVM fork. The main issue is that some patches still need to be revised, and the fork currently lags behind the LLVM version supported by Rust. As a result, Rust and other software would also need to be patched to work with it.

>  But why LLVM support is needed? Redox tooling is generally better with GCC.

GCC is out of scope for this work. I’m more familiar with adding platform support to LLVM than to GCC, so I’m focusing on LLVM for practical reasons.
