From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hdf5plugin: avoid cpuinfo in build
Date: Sat, 16 May 2026 11:03:06 +0000
Message-ID: <520713.c4466651574@nixpkgs.nixlore.dev>
In-Reply-To: <520713@nixpkgs.nixlore.dev>
References: <520713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520713#issuecomment-4466651574
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64 should be unaffected, docs say only x86 does the probing.
I don't quite understand how this is ZHF though: Afaiui this is "just" a purity issue, not an actual build failure.
I am also somewhat sceptical about how good of an idea it is to disable e.g. AVX2 support. Avx2 is somewhat common, i wouldn't be entirely surprised if some user actually runs that code path.
