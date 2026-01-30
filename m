From: "metalmatze" <metalmatze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pyrra: init at 0.9.3
Date: Fri, 30 Jan 2026 18:49:56 +0000
Message-ID: <485430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485430
X-GitHub-Login: metalmatze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Pyrra](https://github.com/pyrra-dev/pyrra) is a tool that makes Service Level Objectives (SLOs) with Prometheus manageable, accessible, and easy to use. It provides a web UI and API for managing SLO configurations and visualizing SLO performance.
I am the co-creator and maintainer of Pyrra.

@numbleroot and I followed the same approach as the existing `parca` package, building a Go binary with an embedded React UI. The tech stack is super close and I'm familiar with Parca as I'm also a maintainer of Parca.

### Future Work

We're also planning on bringing a module for both Pyrra and Parca for easier use and configuration in the near future. I want to use both of these on my NixOS based NAS. I therefore have some long lasting interest in improving both of these.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/485430
base-commit: b9d393b842c0623e0a1bdb6c722466dc3e9fe0ce
