From: "mrdev023" <mrdev023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxPackages.hid-fanatecff: install module via modules_install
Date: Wed, 21 Oct 2026 13:46:39 +0000
Message-ID: <576845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576845
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inspired by https://github.com/NixOS/nixpkgs/pull/576293/changes
See: https://github.com/NixOS/nixpkgs/pull/571181

Fix:
```bash
linux-7.3-modules> cat: kernel/drivers/hid/hid-fanatec.ko.cer: No such file or directory
error: Cannot build '/nix/store/wqjjymhab71sd1l2zzpd1i8qwbysq6cg-linux-7.3-modules.drv'.
       Reason: builder failed with exit code 123.
       Output paths:
         /nix/store/n18a2rsqrphj9qinpqmalh4zz3143cqy-linux-7.3-modules
       Last 5 log lines:
       > structuredAttrs is enabled
       > created 306 symlinks in user environment
       > structuredAttrs is enabled
       > kernel version is 7.3.0
       > cat: kernel/drivers/hid/hid-fanatec.ko.cer: No such file or directory
       For full logs, run:
         nix log /nix/store/wqjjymhab71sd1l2zzpd1i8qwbysq6cg-linux-7.3-modules.drv
```
## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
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
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/576845
base-commit: 48027ec2d26875606f025833d879ac2333998d90
