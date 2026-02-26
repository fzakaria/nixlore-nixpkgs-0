From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: fix rust cross-compilation
Date: Thu, 26 Feb 2026 18:47:03 +0000
Message-ID: <494424.c3968526473@nixpkgs.nixlore.dev>
In-Reply-To: <494424@nixpkgs.nixlore.dev>
References: <494424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494424#issuecomment-3968526473
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rust-lang/cargo/issues/6790

right, i forgot `--out-dir` was unstable. and so is its replacement `--artifact-dir`. the wrapper approach would require finding a stable equivalent to this.
