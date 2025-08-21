From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/46] [25.05] Backport claude-code
Date: Thu, 21 Aug 2025 06:24:38 +0000
Message-ID: <435492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435492
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was not sure whether everything has to be cherry picked individually, but did it, as per https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#manually-backporting-changes

Requested originally in https://github.com/NixOS/nixpkgs/issues/431974#issuecomment-3208054236

Also had to backport d353bd94f7bbbb30206a33092607fbdba549ceb7 because otherwise the build fails

Fixes #432268
Fixes #431974

- **claude-code: 0.2.109 -> 0.2.122**
- **claude-code: 0.2.122 -> 1.0.0**
- **claude-code: 1.0.0 -> 1.0.2**
- **claude-code: 1.0.2 -> 1.0.3**
- **claude-code: 1.0.3 -> 1.0.5**
- **claude-code: 1.0.5 -> 1.0.6**
- **claude-code: 1.0.6 -> 1.0.11 (#413858)**
- **claude-code: 1.0.11 -> 1.0.17**
- **claude-code: 1.0.17 -> 1.0.21**
- **claude-code: 1.0.21 -> 1.0.24**
- **claude-code: add omarjatoi to maintainers**
- **claude-code: 1.0.24 -> 1.0.29**
- **claude-code: 1.0.29 -> 1.0.30**
- **claude-code: 1.0.30 -> 1.0.33 (#419510)**
- **claude-code: 1.0.33 -> 1.0.35**
- **claude-code: 1.0.35 -> 1.0.38**
- **claude-code: 1.0.38 -> 1.0.41**
- **claude-code: 1.0.41 -> 1.0.43**
- **claude-code: 1.0.43 -> 1.0.44**
- **claude-code: fix issue with DEV=true**
- **claude-code: 1.0.44 -> 1.0.48**
- **claude-code: 1.0.48 -> 1.0.51**
- **claude-code: 1.0.51 -> 1.0.53**
- **claude-code: 1.0.53 -> 1.0.54**
- **claude-code: 1.0.54 -> 1.0.55**
- **claude-code: 1.0.55 -> 1.0.56**
- **claude-code: 1.0.56 -> 1.0.57**
- **claude-code: 1.0.57 -> 1.0.58**
- **claude-code: 1.0.58 -> 1.0.60**
- **claude-code: 1.0.60 -> 1.0.61**
- **claude-code: add markus1189 to maintainers**
- **claude-code: 1.0.61 -> 1.0.62**
- **claude-code: 1.0.62 -> 1.0.64**
- **claude-code: 1.0.64 -> 1.0.65**
- **claude-code: 1.0.65 -> 1.0.67**
- **claude-code: 1.0.67 -> 1.0.69 (#431362)**
- **claude-code: 1.0.69 -> 1.0.70**
- **claude-code: 1.0.70 -> 1.0.71**
- **claude-code: 1.0.71 -> 1.0.72**
- **claude-code: 1.0.72 -> 1.0.73**
- **claude-code: 1.0.73 -> 1.0.74**
- **claude-code: 1.0.74 -> 1.0.80**
- **claude-code: 1.0.80 -> 1.0.81**
- **claude-code: 1.0.81 -> 1.0.83**
- **claude-code: 1.0.83 -> 1.0.84**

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/435492
base-commit: 4dc5018e59e66e3d850b3807ed7e42ed6aaeef88
