From: "haansn08" <haansn08@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xmpp-dns: init at 0.6.3
Date: Sun, 05 Jul 2026 18:20:34 +0000
Message-ID: <538745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538745
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xmpp-dns is a CLI tool to check XMPP SRV records:
https://salsa.debian.org/mdosch/xmpp-dns

It has already been packaged in Debian, Kali Linux, openSUSE, among others:
https://repology.org/project/xmpp-dns/versions

Example output:
```
$(nix-build --no-out-link -A xmpp-dns)/bin/xmpp-dns conversations.im
xmpps-client xmpps.conversations.im. 443
Priority: 1 Weight: 0

xmpp-client xmpp.conversations.im. 5222
Priority: 5 Weight: 0

xmpp-client xmpps.conversations.im. 80
Priority: 10 Weight: 0

xmpps-server xmpps.conversations.im. 5269
Priority: 1 Weight: 0

xmpp-server xmpp.conversations.im. 5269
Priority: 5 Weight: 0

Host-meta:
Websocket: wss://xmpp.conversations.im:443/websocket
BOSH: https://xmpp.conversations.im/bosh
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/538745
base-commit: 2d7bb9535790f3dc08c79e4f325e1b749cb71eba
