From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Detect ELF ABI version for bpf build on powerpc64
Date: Mon, 21 Jul 2025 11:49:06 +0000
Message-ID: <426919.c3096415378@nixpkgs.nixlore.dev>
In-Reply-To: <426919@nixpkgs.nixlore.dev>
References: <426919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426919#issuecomment-3096415378
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That'll need abit more work then, because `_CALL_ELF=2` by itself isn't *wrong*… depending on the ABI that the compiler is built to (be able to) target. Can try.
