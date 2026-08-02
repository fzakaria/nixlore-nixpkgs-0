From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopher64: 1.1.20 -> 1.1.34
Date: Sun, 02 Aug 2026 02:49:51 +0000
Message-ID: <548293.c5154776429@nixpkgs.nixlore.dev>
In-Reply-To: <548293@nixpkgs.nixlore.dev>
References: <548293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548293#issuecomment-5154776429
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But yeah, it does build with GCC now.  I wonder if it's related with some behavior changes about .cargo/config.toml, because the `env.CC = "clang"` it set didn't force us to use clang, but the `-fuse-ld=lld` did.
