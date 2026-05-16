From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hdf5plugin: avoid cpuinfo in build
Date: Sat, 16 May 2026 12:33:24 +0000
Message-ID: <520713.r4303640914@nixpkgs.nixlore.dev>
In-Reply-To: <520713@nixpkgs.nixlore.dev>
References: <520713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520713#pullrequestreview-4303640914
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

True, I forgot cross makes this somewhat annoying.
None of the avx/sse flags are default true on what hydra builds, so just disabling or defaulting to false would effectively be the same in the default configuration. Makes sense to me, though i'll wait for @pbsds to hit the button after a final judgement call.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
