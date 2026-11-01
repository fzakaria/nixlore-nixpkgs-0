From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monolith: 2.10.1 -> 2.12.0
Date: Sun, 01 Nov 2026 21:54:22 +0000
Message-ID: <581538.r5730453480@nixpkgs.nixlore.dev>
In-Reply-To: <581538@nixpkgs.nixlore.dev>
References: <581538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581538#pullrequestreview-5730453480
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. source hash matches upstream v2.11.7, builds on x86_64-linux with checks on: 357 tests pass, incl. the cli tests you un-skipped. `monolith --version` ok, bundled a local html+css and fetched https://example.com fine. confirmed reqwest uses rustls in Cargo.toml, so dropping openssl/pkg-config is right.

Reviewed-by: kamadorueda <kamadorueda@users.noreply.github.com>
