From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: t-rex
Date: Wed, 13 Nov 2024 17:02:57 +0000
Message-ID: <355705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355705
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

1. nix build .#t-rex

### Build log
```
error[E0282]: type annotations needed for `Box<_>`
  --> /build/t-rex-0.15.0-alpha3-vendor.tar.gz/time/src/format_description/parse/mod.rs:83:9
   |
83 |     let items = format_items
   |         ^^^^^
...
86 |     Ok(items.into())
   |              ---- type must be known at this point
   |
   = note: this is an inference error on crate `time` caused by an API change in Rust 1.80.0; update `time` to version `>=0.3.35` by calling `cargo update`
error: could not compile `time` (lib) due to 1 previous error
```
Logs: https://termbin.com/ez03

### Additional context

- I'm reporting a false positive build. I don't care about this package.

### Notify maintainers

CC @NixOS/geospatial

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355705
