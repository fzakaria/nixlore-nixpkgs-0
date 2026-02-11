From: "easrng" <easrng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdktf-cli: fix: use nodejs_20
Date: Wed, 11 Feb 2026 15:50:18 +0000
Message-ID: <489273.c3885318352@nixpkgs.nixlore.dev>
In-Reply-To: <489273@nixpkgs.nixlore.dev>
References: <489273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489273#issuecomment-3885318352
X-GitHub-Login: easrng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> node-pty-prebuilt-multiarch claims that 22 should work

If you look at the provided NAPI binaries, the linux aarch64 ones only support up to the node 20 abi.
