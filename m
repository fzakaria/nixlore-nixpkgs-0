From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] aws-*: update
Date: Mon, 15 Sep 2025 12:55:57 +0000
Message-ID: <443152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443152
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CC @peterwaller-arm

Related:
- #442740

Previously:
- https://github.com/NixOS/nixpkgs/pull/428410

I built and tested Nix with these patches.

## Updates

1. **aws-c-auth**: Updated from version `0.9.0` to `0.9.1`
   [Diff](https://github.com/awslabs/aws-c-auth/compare/v0.9.0...v0.9.1)

2. **aws-c-event-stream**: Updated from version `0.5.5` to `0.5.7`
   [Diff](https://github.com/awslabs/aws-c-event-stream/compare/v0.5.5...v0.5.7)

3. **aws-c-s3**: Updated from version `0.8.6` to `0.8.7`
   [Diff](https://github.com/awslabs/aws-c-s3/compare/v0.8.6...v0.8.7)

4. **aws-c-io**: Updated from version `0.21.2` to `0.22.0`
   [Diff](https://github.com/awslabs/aws-c-io/compare/v0.21.2...v0.22.0)

5. **aws-crt-cpp**: Updated from version `0.33.1` to `0.34.3`
   [Diff](https://github.com/awslabs/aws-crt-cpp/compare/v0.33.1...v0.34.3)

6. **aws-sdk-cpp**: Updated from version `1.11.612` to `1.11.647`
   [Diff](https://github.com/aws/aws-sdk-cpp/compare/1.11.612...1.11.647)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/443152
base-commit: 85b587287bc6ecffe4cb954d99533eefce5fbf7e
