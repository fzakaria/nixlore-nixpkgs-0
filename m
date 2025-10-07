From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audit: disable asan test for auparse
Date: Tue, 07 Oct 2025 18:41:56 +0000
Message-ID: <449606.c3378190472@nixpkgs.nixlore.dev>
In-Reply-To: <449606@nixpkgs.nixlore.dev>
References: <449606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449606#issuecomment-3378190472
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  inexplicable reasons 

Possibly explicable reasons: hardened kernel raises mmap_rnd_bits to 32, asan is unhappy with that, but llvm 20+ asan should be happy and it's still broken in pksLLVM.audit
