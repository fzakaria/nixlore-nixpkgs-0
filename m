From: "thelolcoder2007" <thelolcoder2007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] zabbix80.{server-mysql,server-pgsql,proxy-mysql,proxy-pgsql,proxy-sqlite,agent,agent2,web,plugins.{ember-plus,mongodb,mssql,postgresql}}: Init at 8.0.0
Date: Thu, 05 Nov 2026 14:49:24 +0000
Message-ID: <583646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583646
X-GitHub-Login: thelolcoder2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extend the Zabbix packages to include Zabbix 8.0, which has been released as stable on November 5th, 2026 <https://www.zabbix.com/rn/rn8.0.0>
Since the `zabbix{60,70,74}.*` maintainers get reused for Zabbix 8.0, I want to ask those maintainers (specifically @bstanderline @mmahut @PsyanticY @aanderse (for the Zabbix server, proxy, agent, agent2, and web, including variants) and @gador (for `zabbix{60,70,74}.plugins.postgresql`) if they want to be associated with the Zabbix 8.0. If not, please send me a message through either Matrix (`@erents:dapperepoging.nl`), email (`thomas =dot= erents =at= gmail =dot= com`, with GPG keys available on keys.openpgp.org, keyserver.ubuntu.com and pgp.surf.nl), or as a response to this PR, and we will work something out.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/583646
base-commit: 6640e3630124f6cfa6b3b2475fa418ae39a62450
