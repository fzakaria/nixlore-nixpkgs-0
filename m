From: "RheoTommy" <RheoTommy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] golink: 1.0.0-unstable-2026-07-03 -> 1.0.0-unstable-2026-10-27
Date: Wed, 11 Nov 2026 05:44:26 +0000
Message-ID: <586567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586567
X-GitHub-Login: RheoTommy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails with the current Go toolchain, in the vendored github.com/go-json-experiment/json:

    vendor/github.com/go-json-experiment/json/alias.go:618:21: undefined: json.SkipFunc
    vendor/github.com/go-json-experiment/json/alias.go:957:14: undefined: json.DiscardUnknownMembers

Upstream has updated Go and its dependencies since then, and the current upstream HEAD builds.

Diff: https://github.com/tailscale/golink/compare/30223ca66c2dad29356b6266254e1bf4af921f28...d02fb073fd1cb92f034aee40f1d3c6c846fecff1

I built this on x86_64-linux and checked that `golink -dev-listen 127.0.0.1:18080` starts and serves its page.

The commit and this description were written with the assistance of Claude Code (claude-fable-5-2). I reviewed the change myself.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/586567
base-commit: 8c9852de0834ee201b5723da4c5fe0bd5bc0afe9
