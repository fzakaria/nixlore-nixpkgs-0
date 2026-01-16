From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "cargo-vendor-dir" builds on remote builder causing bad performance
Date: Fri, 16 Jan 2026 13:24:04 +0000
Message-ID: <480101.c3760010282@nixpkgs.nixlore.dev>
In-Reply-To: <480101@nixpkgs.nixlore.dev>
References: <480101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480101#issuecomment-3760010282
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for the record:
AFAICT this is about `importCargoLock`/`cargoLock.lockFile` functionality, which fetches each crate one-by-one,
and not the FOD based `fetchCargoVendor`/`cargoHash` functionality, which fetches everything into one (or two) derivation(s).

I can't really help with this issue more, because I've never used remote builders, but I wanted to clarify this stuff.
