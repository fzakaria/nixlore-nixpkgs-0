From: "koffydrop" <koffydrop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] nushell: various updates
Date: Thu, 08 Oct 2026 21:13:25 +0000
Message-ID: <571876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571876
X-GitHub-Login: koffydrop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tests for nu_plugin_polars and nu_plugin_formats fail without the patch (https://github.com/nushell/nushell/issues/19193)
nushell's `passthru.tests` build after applying https://github.com/NixOS/nixpkgs/pull/571757
also added myself to nushell's maintainer list

supersedes:
- https://github.com/NixOS/nixpkgs/pull/567469
- https://github.com/NixOS/nixpkgs/pull/568410
- https://github.com/NixOS/nixpkgs/pull/571758

changelogs:
- nushell [0.116.0](https://www.nushell.sh/blog/2026-09-26-nushell_v0_116_0.html), [0.116.1](https://www.nushell.sh/blog/2026-10-04-nushell_v0_116_1.html)
- [nushellPlugins.skim](https://github.com/idanarye/nu_plugin_skim/releases/tag/v0.31.0)
- [nushellPlugins.bson](https://github.com/Kissaki/nu_plugin_bson/releases/tag/v26.1150.0)
- [nushellPlugins.desktop_notifications](https://github.com/fmotalleb/nu_plugin_desktop_notifications/releases/tag/v0.116.0)
- [nushellPlugins.highlight](https://github.com/cptpiepmatz/nu-plugin-highlight/releases/tag/v1.4.17%2B0.115.1)
- [nushellPlugins.units](https://github.com/JosephTLyons/nu_plugin_units/blob/main/CHANGELOG.md#september-26-2026---v019)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/571876
base-commit: 9a32621949da0bca6e842f17b49fd34cfc31a428
