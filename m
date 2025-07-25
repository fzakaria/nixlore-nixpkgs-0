From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Detect ELF ABI version for bpf build on powerpc64
Date: Fri, 25 Jul 2025 22:22:38 +0000
Message-ID: <426919.c3120552725@nixpkgs.nixlore.dev>
In-Reply-To: <426919@nixpkgs.nixlore.dev>
References: <426919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426919#issuecomment-3120552725
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@OPNA2608 the upstream PR already landed, I asked about it being backported to 257.x in https://github.com/systemd/systemd/pull/38307#issuecomment-3120543119.

In the meantime, can you update this PR to be a `lib.optionals`  `fetchpatch`'ed https://github.com/systemd/systemd/commit/b676aeaee18044f51f9644d8e5ae4e7497581a44.patch, including a link to https://github.com/systemd/systemd/pull/38307#issuecomment-3120543119 in a comment above.

Considering the upstream PR is already merged, the URL won't disappear, and if it stays conditionalized on the platform it could go to master directly, without a staging round.
