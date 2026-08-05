From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: add MODULE_DECOMPRESS to common-config.nix
Date: Wed, 05 Aug 2026 06:39:41 +0000
Message-ID: <546157.c5188440938@nixpkgs.nixlore.dev>
In-Reply-To: <546157@nixpkgs.nixlore.dev>
References: <546157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546157#issuecomment-5188440938
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And are the above xz flags optimal?

I took those specific flags from [`linux/scripts/Makefile.modinst`](https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/scripts/Makefile.modinst?h=v7.1#n151). I also found a claim in a test file that 1 MiB is the [maximum supported dictionary size](https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/lib/xz/xz_dec_test.c?h=v7.1#n16), though I haven’t found this corroborated in the actual code.
