From: "DontBlameMe99" <DontBlameMe99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] t3code: 0.1.5 -> 0.1.6
Date: Sat, 31 Oct 2026 22:13:41 +0000
Message-ID: <581559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581559
X-GitHub-Login: DontBlameMe99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update `t3code` from 0.1.5 to 0.1.6.

- [Changelog](https://github.com/pingdotgg/t3code/releases/tag/v0.1.6)
- Resolves #581557

Only the `src` and `pnpmDeps` hashes change; packaging-relevant paths (`apps/web/vite.config.ts` host patch, icons, workspace names) are unchanged, and `native/resource-monitor/Cargo.lock` is unchanged so its `cargoHash` stays valid.

*This pull request was drafted with the help of an AI assistant (pi, deepseek-v4.1-flash) and reviewed by the author before submission.*

Verified by a maintainer-triggered `nixpkgs-review` run ([result](https://github.com/NixOS/nixpkgs/pull/581559#issuecomment-6550276600)): `t3code` builds on x86_64-linux, aarch64-linux and aarch64-darwin.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests

---
GitHub: https://github.com/NixOS/nixpkgs/pull/581559
base-commit: d707009b02382e95f8176d1e2351be00f643d6f5
