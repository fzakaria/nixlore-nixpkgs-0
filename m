From: "sebsgent" <sebsgent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] btcpayserver: 2.4.7 -> 2.5.0
Date: Thu, 10 Dec 2026 22:13:07 +0000
Message-ID: <600524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600524
X-GitHub-Login: sebsgent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210221307.9uiq7ASkXSshoMj4zO3vw7ALSQODV0Z99Rose-WBAdA@z>

Release: https://github.com/btcpayserver/btcpayserver/releases/tag/v2.5.0
Changelog: https://github.com/btcpayserver/btcpayserver/blob/v2.5.0/Changelog.md

Upstream "Breaking changes" (quoted verbatim; PR numbers and author handles omitted):

> * **Translations**: Remove language fallback chains; translation dictionaries no longer inherit from another language.
> * **Checkout**: Remove the language selector from the checkout page; configure the storefront language in store settings instead
> * **Upgrades**: Require servers older than 2.0.0 to upgrade to 2.0.x before upgrading to this release
> * **Checkout translations**: No longer bundle non-English checkout translations. Download the appropriate language pack under **Server Settings > Translations** if the merchants use a language other than English. After upgrading to 2.5.0, update installed language packs to get the latest translations
> * **On-chain payments**: Require at least one confirmation before settling invoices, including for stores previously accepting unconfirmed payments
> * **Payjoin**: Remove Payjoin sending and receiving support, including related settings and API options
> * **File storage**: Remove Amazon S3, Azure Blob Storage, and Google Cloud Storage backends; store uploads locally without additional setup. Operators using cloud storage must move existing files to local storage

Assisted-by: Claude Code (Claude Opus 5.5)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/600524
base-commit: c97f32be9dc64cd8212db76c53960275379b752c
