From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rure: use the upstream Cargo.lock
Date: Sun, 06 Dec 2026 10:38:11 +0000
Message-ID: <598183.c7456001684@nixpkgs.nixlore.dev>
In-Reply-To: <598183@nixpkgs.nixlore.dev>
References: <598183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598183#issuecomment-7456001684
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does `rure` now publish a new release every time `regex` (i.e. `rust-regex`) publishes a new release? This has not been the case in the past and it would prevent us from using the latest `rust-regex` for `rure` with this scheme.
