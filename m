From: "nuclearcanopy" <nuclearcanopy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] intel-gpu-tools: 2.3 -> 2.6
Date: Mon, 26 Oct 2026 22:26:31 +0000
Message-ID: <579416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579416
X-GitHub-Login: nuclearcanopy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Three releases behind. Pulls in a jansson runtime dep (runner/meson.build JSON output) and a libpci dep (pciutils, lspci-based GPU enumeration in lsgpu), and needs patchShebangs over docs/ too since 2.6 generates man pages via a docs/reference/igt-gpu-tools/*.py script with a /usr/bin/env shebang that wasn't covered by the existing patchShebangs scope.

> [!NOTE]
> **AI disclosure:** this patch and this description were written with Claude Code (Claude Sonnet 5, `claude-sonnet-5`). I reviewed the diff in full, understand it, and take full responsibility for its correctness.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/579416
base-commit: 95d9e90bc9ed2de72ba9cad2f0652bb8431acfcd
