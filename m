From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elan: use bundled clang and ld.lld
Date: Fri, 05 Dec 2025 14:28:28 +0000
Message-ID: <457058.c3617150051@nixpkgs.nixlore.dev>
In-Reply-To: <457058@nixpkgs.nixlore.dev>
References: <457058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457058#issuecomment-3617150051
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into this trying to build a Lean project that seems to break if the bundled lean toolchain is mixed with a compiler other than the bundled C compiler.
