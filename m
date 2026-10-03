From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] linuxPackages.ebpf-headers: init
Date: Sat, 03 Oct 2026 12:44:59 +0000
Message-ID: <569786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569786
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

This adds `vmlinux.h` extracted from BTF for downstream consumers such as systemd. Discussed multiple times in #404715 #404864.

This is part 1.
Next part is to introduce `linuxPackages.systemd` (part 2), after that: enable nsresourced/mountfsd with a test (part 3), finally: NixOS can default to the current kernel's systemd (part 4).

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
- [x] Tested basic functionality in a further chain
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/569786
base-commit: 85125d2682af00cfe17e4f94a9d18ea0a1de5419
