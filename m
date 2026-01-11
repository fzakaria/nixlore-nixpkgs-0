From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [release-25.11] n8n: 1.121.3 -> 1.123.11
Date: Sun, 11 Jan 2026 13:02:58 +0000
Message-ID: <479020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479020
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/n8n-io/n8n/releases/tag/n8n%401.123.11

> Fixed CVEs:
> CVE 	Package 	Fixed Version
> [CVE-2025-66414](https://github.com/advisories/GHSA-w48q-cv73-mx4w) 	@modelcontextprotocol/sdk 	1.25.1
> [CVE-2025-65945](https://github.com/advisories/GHSA-869p-cjfg-cm3x) 	jws 	3.2.3 / 4.0.1
> [CVE-2025-68665](https://github.com/advisories/GHSA-r399-636x-v7f6) 	langchain 	1.2.3
> [CVE-2025-14874](https://github.com/advisories/GHSA-46j5-6fg5-4gv3) 	nodemailer 	7.0.11
> [CVE-2025-15284](https://github.com/advisories/GHSA-6rw7-vpxm-498p) 	qs 	6.14.1
> [CVE-2025-64756](https://github.com/advisories/GHSA-5j98-mcp5-4vw2) 	glob 	10.5.0 (already had override)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/479020
base-commit: d23f233f90fe7d041a00525e0e04fd7fd2733ecf
