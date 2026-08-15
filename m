From: "LostAttractor" <LostAttractor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qq: 2026-07-30 -> 2026-08-12
Date: Sat, 15 Aug 2026 19:02:58 +0000
Message-ID: <553067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553067
X-GitHub-Login: LostAttractor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update QQ to the vendor builds dated 2026-08-12:

- Linux: `3.2.32-2026-07-30` -> `3.2.32-2026-08-12`
- aarch64-darwin: `6.9.99-2026-07-30` -> `7.0.0-2026-08-12`

Updated with:

`nix-shell maintainers/scripts/update.nix --argstr package qq --arg skip-prompt true`

Automation disclosure: The package sources were updated using the existing update script. PR preparation was assisted by OpenCode using GPT-5.6 Sol.

## Things done

### Built on platform

- [x] x86_64-linux
- [ ] aarch64-linux
- [ ] aarch64-darwin

### Tested, as applicable

- [ ] [NixOS tests] in [nixos/tests].
- [ ] [Package tests] at `passthru.tests`.
- [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [ ] Nixpkgs release notes: package update when the change is major or breaking.
- [ ] NixOS release notes: module addition or significant module update.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/553067
base-commit: 2b3442b1c71434ab4a90f9f01495f03a201ef07f
