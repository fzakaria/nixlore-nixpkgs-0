From: "grandjeanlab" <grandjeanlab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] octobot: init at 2.1.1
Date: Fri, 03 Apr 2026 11:14:26 +0000
Message-ID: <506272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506272
X-GitHub-Login: grandjeanlab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Octobot is an open source crypto trading bot.
https://github.com/Drakkar-Software/OctoBot

I tried to build package from source with 'buildPythonApplication`, but couldn't get all the dependencies and versions right, so I stick to using the binary released by the devs. 

third attempt at a pull request after: 
https://github.com/NixOS/nixpkgs/pull/505971 and https://github.com/NixOS/nixpkgs/pull/506114

sorry, I keep making rookie GH mistakes. thank you for your patience (!!!)

thanks to @MiniHarinn  and @yzhou216 for the initial code review.

## Things done

- Built on platform:
  - [x ] x86_64-linux
  - [x ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/506272
base-commit: c6a0bcbe81e3bf2f4703f1dec67f2c5f4a6f13f0
