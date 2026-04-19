From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nginx: 1.28.3 -> 1.30.0
Date: Sun, 19 Apr 2026 21:18:32 +0000
Message-ID: <511564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511564
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nginx.org/en/CHANGES-1.30

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 511564 --additional-package nginx.tests`
Commit: `d5b8f4fdd73d9eb9f72b873c102a5dfcf957ddb6`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nginx.tests.variants.tengine

  :white_check_mark: 39 packages built:

- devpi-client
- devpi-client.dist
- devpi-server
- nginx (nginxStable)
- nginx.doc (nginxStable.doc)
- nginx.tests.acme-integration
- nginx.tests.acme-integration-without-reload
- nginx.tests.nginx
- nginx.tests.nginx-auth
- nginx.tests.nginx-etag
- nginx.tests.nginx-etag-compression
- nginx.tests.nginx-globalredirect
- nginx.tests.nginx-http3.angie
- nginx.tests.nginx-http3.nginx
- nginx.tests.nginx-proxyprotocol
- nginx.tests.nginx-pubhtml
- nginx.tests.nginx-sso
- nginx.tests.nginx-status-page
- nginx.tests.nginx-unix-socket
- nginx.tests.variants.angie
- nginx.tests.variants.nginxMainline
- nginx.tests.variants.nginxShibboleth
- nginx.tests.variants.nginxStable
- nginx.tests.variants.openresty
- nginxShibboleth
- nginxShibboleth.doc
- python313Packages.devpi-ldap
- python313Packages.devpi-ldap.dist
- python313Packages.devpi-server
- python313Packages.devpi-server.dist
- python313Packages.devpi-web
- python313Packages.devpi-web.dist
- python314Packages.devpi-ldap
- python314Packages.devpi-ldap.dist
- python314Packages.devpi-server
- python314Packages.devpi-server.dist
- python314Packages.devpi-web
- python314Packages.devpi-web.dist
- tests.testers.lycheeLinkCheck.network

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
GitHub: https://github.com/NixOS/nixpkgs/pull/511564
base-commit: cea9d7c588bc8c1dbead581377ce166ead6817ff
