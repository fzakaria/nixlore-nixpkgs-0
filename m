From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] [25.11] istioctl: 1.28.0 -> 1.28.6
Date: Sun, 10 May 2026 13:57:23 +0000
Message-ID: <518708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518708
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff: https://github.com/istio/istio/compare/1.28.0...1.28.6
news: https://istio.io/latest/news/

I can't find anything breaking in the changelog so this should be fine backporting. I can also target `1.28.6` if that's preferred though.

Closes #498851
Closes #498858
Closes #518018

Backports #467687
Backports #467687
Backports #481961

nixpkgs-review
## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518708`
Commit: [`8432a9daf7d5ff361818bde9ca80bcac82fbf953`](https://github.com/NixOS/nixpkgs/commit/8432a9daf7d5ff361818bde9ca80bcac82fbf953) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8432a9daf7d5ff361818bde9ca80bcac82fbf953..pull/518708/head))
Merge: [`16c671801a309e61632905bee0f5771fd8af23c8`](https://github.com/NixOS/nixpkgs/commit/16c671801a309e61632905bee0f5771fd8af23c8)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/25630705837

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- istioctl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- istioctl

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- istioctl

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- istioctl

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
GitHub: https://github.com/NixOS/nixpkgs/pull/518708
base-commit: 824f8595245d6f66603e8046e485f062ae82011b
