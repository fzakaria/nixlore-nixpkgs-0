From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] postgresql: security patches of 2026-05-14
Date: Thu, 14 May 2026 22:53:11 +0000
Message-ID: <520239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520239
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.postgresql.org/about/news/postgresql-184-1710-1614-1518-and-1423-released-3297/

- **postgres_14: 14.22 -> 14.23**
- **postgres_15: 15.17 -> 15.18**
- **postgres_16: 16.13 -> 16.14**
- **postgres_17: 17.9 -> 17.10**
- **postgres_18: 18.3 -> 18.4**

This fixes the following vulnerabilities:

- [CVE-2026-6472](https://nvd.nist.gov/vuln/detail/CVE-2026-6472)
- [CVE-2026-6473](https://nvd.nist.gov/vuln/detail/CVE-2026-6473)
- [CVE-2026-6474](https://nvd.nist.gov/vuln/detail/CVE-2026-6474)
- [CVE-2026-6475](https://nvd.nist.gov/vuln/detail/CVE-2026-6475)
- [CVE-2026-6476](https://nvd.nist.gov/vuln/detail/CVE-2026-6476)
- [CVE-2026-6477](https://nvd.nist.gov/vuln/detail/CVE-2026-6477)
- [CVE-2026-6478](https://nvd.nist.gov/vuln/detail/CVE-2026-6478)
- [CVE-2026-6479](https://nvd.nist.gov/vuln/detail/CVE-2026-6479)
- [CVE-2026-6637](https://nvd.nist.gov/vuln/detail/CVE-2026-6637)
- [CVE-2026-6638](https://nvd.nist.gov/vuln/detail/CVE-2026-6638)

Postgres 14 has been announced to be EOL as well, we should drop this afterwards IMHO, but I'll leave this desicion to the maintainers.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/520239
base-commit: 9885d46f5002d060d38adda8cc3d789847e12a2a
