From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Update botocore packages
Date: Sun, 25 Jan 2026 22:14:36 +0000
Message-ID: <483780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483780
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* python3Packages.cfn-lint: 1.41.0 -> 1.43.4
  * Diff: https://github.com/aws-cloudformation/cfn-lint/compare/v1.41.0...v1.43.4
  * Changelog: https://github.com/aws-cloudformation/cfn-lint/blob/v1.43.4/CHANGELOG.md
* python3Packages.aws-sam-translator: 1.103.0 -> 1.106.0
  * Diff: https://github.com/aws/serverless-application-model/compare/v1.103.0...v1.106.0
  * Changelog: https://github.com/aws/serverless-application-model/releases/tag/v1.106.0
* python3Packages.aiobotocore: 2.24.2 -> 3.1.1
  * Diff: https://github.com/aio-libs/aiobotocore/compare/2.24.2...3.1.1
  * Changelog: https://github.com/aio-libs/aiobotocore/blob/3.1.1/CHANGES.rst
* python3Packages.s3transfer: 0.13.1 -> 0.16.0
  * Diff: https://github.com/boto/s3transfer/compare/0.13.1...0.16.0
  * Changelog: https://github.com/boto/s3transfer/blob/0.16.0/CHANGELOG.rst
* python3Packages.{botocore,boto3}: 1.40.18 -> 1.42.36
  * Diff: https://github.com/boto/botocore/compare/1.40.18...1.42.36
  * Changelog: https://github.com/boto/botocore/blob/1.42.36/CHANGELOG.rst
* awscli: 1.42.18 -> 1.44.26
  * Diff: https://github.com/aws/aws-cli/compare/1.42.18...1.44.26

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
GitHub: https://github.com/NixOS/nixpkgs/pull/483780
base-commit: 38b9d1c9196105fa0d2d916cf3876cf94097b089
