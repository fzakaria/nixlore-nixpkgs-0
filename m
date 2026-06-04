From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dix: 1.4.2 -> 2.0.0
Date: Thu, 04 Jun 2026 23:09:15 +0000
Message-ID: <528159.c4626764980@nixpkgs.nixlore.dev>
In-Reply-To: <528159@nixpkgs.nixlore.dev>
References: <528159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528159#issuecomment-4626764980
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/manic-systems/dix/blob/b3ed252b06d929924d0bdda2b52732cb82af6b98/crates/dix/src/lib.rs#L52

This check causes tests to fail inside nix sandbox. Probably should check for `$TMPDIR` instead of `/tmp/`?
