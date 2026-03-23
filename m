From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: make --cap-lints configurable
Date: Mon, 23 Mar 2026 17:00:51 +0000
Message-ID: <502704.r3993204049@nixpkgs.nixlore.dev>
In-Reply-To: <502704@nixpkgs.nixlore.dev>
References: <502704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502704#pullrequestreview-3993204049
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Build this:

```
nix-build -E "with import ./. {}; callPackage pkgs/build-support/rust/build-rust-crate/test {}" -A test --no-out-link 2>&1
```

Reviewed-by: Mic92 <Mic92@users.noreply.github.com>
