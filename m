From: "Videl" <Videl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lemonade-ai: init at 10.8.1, nixos/lemonade-ai: init
Date: Mon, 09 Mar 2026 19:14:58 +0000
Message-ID: <498314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498314
X-GitHub-Login: Videl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This program is a pretty good interface for running LLMs.
I'm currently trying to run LLMs on my laptop, and as such I wanted to try out this project made by AMD.

Part of the project is used to download models and components running them (whisper, llamacpp), but this is not mandatory feature. I have tried to correctly link to llamacpp and have had good success there, so I am ready to have my changes up for review.

- https://lemonade-server.ai/
- https://github.com/lemonade-sdk/lemonade

I based the branch off https://channels.nixos.org/nixpkgs-unstable/git-revision to facilitate tests.
I also did the module but I am not sure if I have to open a PR for the module or if I can put it here. I am running it locally and it works (x86_64-linux, framework laptop).

I am not sure if I have to do anything for the NixOS release notes about the module (it is my first module!).

I am going to try to move the package-lock.json file in the project.

Thanks!

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [X] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/498314
base-commit: 709592197675b569aeaf6a68eb66365226a7c718
