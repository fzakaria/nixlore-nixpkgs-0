From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [26.05] podman: 5.8.2 -> 5.8.4
Date: Sat, 11 Jul 2026 18:32:33 +0000
Message-ID: <536367.c4948303388@nixpkgs.nixlore.dev>
In-Reply-To: <536367@nixpkgs.nixlore.dev>
References: <536367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536367#issuecomment-4948303388
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to only fail to build `glances` and `snouty` sometimes.

The `glances` build failure on `x86_64-linux` and `aarch64-linux` seem to be due to tests, which seem to be flaky tests, as mentioned in https://github.com/NixOS/nixpkgs/pull/536067#issuecomment-4826716836

The `snouty` failure on `aarch64-linux` is because the Rust toolchain can't find a linker for `aarch64-linux-gnu-gcc`.
