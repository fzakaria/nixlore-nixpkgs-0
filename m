From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopher64: 1.1.20 -> 1.1.34
Date: Sun, 02 Aug 2026 03:21:14 +0000
Message-ID: <548293.c5154929468@nixpkgs.nixlore.dev>
In-Reply-To: <548293@nixpkgs.nixlore.dev>
References: <548293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548293#issuecomment-5154929468
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was trying to say that the `env.CC = "clang"` it set didn't take effect (so we can build with GCC), but the `-fuse-ld=lld` did (and breaks aarch64-linux).
