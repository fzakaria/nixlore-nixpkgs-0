From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] .github/PULL_REQUEST_TEMPLATE: reorder checkboxes
Date: Sat, 10 Oct 2026 21:55:27 +0000
Message-ID: <572612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572612
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **.github/PULL_REQUEST_TEMPLATE: order pkgs tests over nixos tests**
- **.github/PULL_REQUEST_TEMPLATE: put contribution guidelines and llm policy first**
- **.github/PULL_REQUEST_TEMPLATE: move "tested basic functionality" under Built**
- **.github/PULL_REQUEST_TEMPLATE.md: move binary and nixpkgs-review testing under "Tested"**

The first commit is for consistency and to accommodate frequency, should be non-controversial.

The second commit is opinionated: The majority of the prs i come across do not tick either of the contribution guideline or llm policy checkboxes. If they tick any checkbox at all it is just whether the package was built or not. Clearly attention gravitates towards the top of the list, so why not put the guideline boxes there?

edit: the third commit and onward is from the discussion below

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Tested, as applicable:
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/572612
base-commit: ae4cb6f9e4fe3a39958da9db116b9e325373edf1
