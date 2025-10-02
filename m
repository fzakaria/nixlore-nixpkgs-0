From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] [25.05] signal-desktop: 7.70.0 -> 7.73.0
Date: Thu, 02 Oct 2025 11:58:33 +0000
Message-ID: <447978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447978
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of https://github.com/NixOS/nixpkgs/pull/446377 and https://github.com/NixOS/nixpkgs/pull/448613.
Resolved merge conflicts caused by:
- https://github.com/NixOS/nixpkgs/commit/899cd214d943ee7fc18a0f4278da06307964bb81
- https://github.com/NixOS/nixpkgs/pull/423089

Also adds `rust_1_89` to fix the failing `ringrtc` build:
```
   Compiling zkgroup v0.9.0 (https://github.com/signalapp/libsignal?tag=v0.78.3#9e2bcb2a)
    error[E0658]: use of unstable library feature `result_flattening`
        --> src/rust/src/webrtc/audio_device_module.rs:1532:14
         |
    1532 |             .flatten()
         |              ^^^^^^^
         |
         = note: see issue #70142 <https://github.com/rust-lang/rust/issues/70142> for more information

    For more information about this error, try `rustc --explain E0658`.
    error: could not compile `ringrtc` (lib) due to 1 previous error
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/447978
base-commit: b4a9eca65f6ac1f372d53f22e7c01c913ef72528
