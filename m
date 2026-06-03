From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] systemd: add readme
Date: Wed, 03 Jun 2026 22:55:22 +0000
Message-ID: <527771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527771
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please read the commit messages for more background.

For for your convenience:

First commit

> systemd: add README
>
> This establishes a repeatable and clear process for preparing and
> testing changes to systemd. It should help existing maintainers to
> follow a consistent process with clear judgment (when these tests pass,
> the change is good to merge) and potential new maintainers.

Second commit

> systemd: add passthru.nixosTests
>
>  Reorganize the passthru.tests to be able to comment out/disable
> individual tests that were previously hidden in an attrset.
>
> Also comment out tests that are currently broken on master. Once this is
> merged, the tests in passthru.nixosTests serve as a hard quality gate
> for merging changes to systemd as per the newly addded README that lives
> next to the systemd derivation. These tests were only commented out
> because I believe they are still valuable and should be fixed. However,
>  actually fixing them is out of scope for this change.
>
> This removed the `installer-systemd-stage-1` tests because they were to
> costly to evaluate and build for normal maintainers. We also don't have
> all the other installer tests here. All tests use systemd, but we need
> to balance the executability in a sensible timescale with test coverage.

## Things done

- Built on platform:
  - [ ] x86_64-linux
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/527771
base-commit: 5cc8c77073b7663d11a43e899c56bbbdad62972f
