From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: update supported platforms
Date: Wed, 13 Aug 2025 13:36:31 +0000
Message-ID: <433283.r3116050101@nixpkgs.nixlore.dev>
In-Reply-To: <433283@nixpkgs.nixlore.dev>
References: <433283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433283#pullrequestreview-3116050101
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can understand the original argument for specifying this list. I'm on the fence on whether we should revert that and allow all architectures, or keep specifying them.

Upstream's master branch has
```
/*
 * Currently supported:
 * x86_64, x32, i386, arm, powerpc, s390, sparc, mips, RV64G, and LoongArch64
 */
```

Is RV64G a special architecture, or just a codename for 64bit riscv?

Should we add mips and all of arm as well?
