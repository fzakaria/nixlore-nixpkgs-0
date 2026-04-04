From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] go-hass-agent: 11.1.2 -> 14.10.3
Date: Sat, 04 Apr 2026 20:37:47 +0000
Message-ID: <506744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506744
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I basically started from scratch because things have changed a lot, multiple times, since 11.1.2. It works for me but I'm very open to suggestions if things aren't done optimally.

Changelogs:

- https://github.com/joshuar/go-hass-agent/releases/tag/v14.10.3
- https://github.com/joshuar/go-hass-agent/releases/tag/v14.10.2
- https://github.com/joshuar/go-hass-agent/releases/tag/v14.10.1
- https://github.com/joshuar/go-hass-agent/releases/tag/v14.10.0
- https://github.com/joshuar/go-hass-agent/releases/tag/v14.9.0
- https://github.com/joshuar/go-hass-agent/releases/tag/v14.8.0
- https://github.com/joshuar/go-hass-agent/releases/tag/v14.7.0
- https://github.com/joshuar/go-hass-agent/releases/tag/v14.6.0
- https://github.com/joshuar/go-hass-agent/releases/tag/v14.5.0
- https://github.com/joshuar/go-hass-agent/releases/tag/v14.3.1
- https://github.com/joshuar/go-hass-agent/releases/tag/v14.3.0
- https://github.com/joshuar/go-hass-agent/releases/tag/v14.2.3
- https://github.com/joshuar/go-hass-agent/releases/tag/v14.2.2
- https://github.com/joshuar/go-hass-agent/releases/tag/v14.2.1
- https://github.com/joshuar/go-hass-agent/releases/tag/v14.2.0
- https://github.com/joshuar/go-hass-agent/releases/tag/v14.1.1
- https://github.com/joshuar/go-hass-agent/releases/tag/v14.1.0
- https://github.com/joshuar/go-hass-agent/releases/tag/v14.0.3
- https://github.com/joshuar/go-hass-agent/releases/tag/v14.0.2
- https://github.com/joshuar/go-hass-agent/releases/tag/v14.0.1
- https://github.com/joshuar/go-hass-agent/releases/tag/v14.0.0
- https://github.com/joshuar/go-hass-agent/releases/tag/v13.3.3
- https://github.com/joshuar/go-hass-agent/releases/tag/v13.3.2
- https://github.com/joshuar/go-hass-agent/releases/tag/v13.3.1
- https://github.com/joshuar/go-hass-agent/releases/tag/v13.3.0
- https://github.com/joshuar/go-hass-agent/releases/tag/v13.2.8
- https://github.com/joshuar/go-hass-agent/releases/tag/v13.2.7
- https://github.com/joshuar/go-hass-agent/releases/tag/v13.2.6
- https://github.com/joshuar/go-hass-agent/releases/tag/v13.2.5
- https://github.com/joshuar/go-hass-agent/releases/tag/v13.2.4
- https://github.com/joshuar/go-hass-agent/releases/tag/v13.2.3
- https://github.com/joshuar/go-hass-agent/releases/tag/v13.2.2
- https://github.com/joshuar/go-hass-agent/releases/tag/v13.2.1
- https://github.com/joshuar/go-hass-agent/releases/tag/v13.2.0
- https://github.com/joshuar/go-hass-agent/releases/tag/v13.1.1
- https://github.com/joshuar/go-hass-agent/releases/tag/v13.1.0
- https://github.com/joshuar/go-hass-agent/releases/tag/v13.0.1
- https://github.com/joshuar/go-hass-agent/releases/tag/v13.0.0
- https://github.com/joshuar/go-hass-agent/releases/tag/v12.0.1
- https://github.com/joshuar/go-hass-agent/releases/tag/v12.0.0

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
GitHub: https://github.com/NixOS/nixpkgs/pull/506744
base-commit: 8f443eb47dcb13c90c648fe8f8efd5718452a23b
