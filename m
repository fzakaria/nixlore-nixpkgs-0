From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.wasi32.llvmPackages.libcxx is broken
Date: Thu, 23 Oct 2025 18:39:57 +0000
Message-ID: <454709.c3438565548@nixpkgs.nixlore.dev>
In-Reply-To: <454709@nixpkgs.nixlore.dev>
References: <454709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454709#issuecomment-3438565548
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has nobody fixed this yet? AFAIK it's just a matter of making sure the compiler package has the `hardeningUnsupportedFlags` passthru defined (and listing the flags in question). A compiler package not defining that implies that all flags are a-ok.
