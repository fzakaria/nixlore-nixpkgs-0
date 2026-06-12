From: "w4tsn" <w4tsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Init iou-cli at 0.3.5
Date: Fri, 12 Jun 2026 20:19:37 +0000
Message-ID: <531140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531140
X-GitHub-Login: w4tsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Init the IOU CLI client (python based) package.

This currently pulls the sources from my private gitlab instance on git.221b.uk. I intend on moving this to codeberg in a fully maintained fashion for broader access and a more stable platform with higher uptime though,

IOU is a new expense tracking / splitting client-server application. The current user-base is small, but a public instance is available on darmstadt.social using auth.darmstadt.social as IdP.

Note that I'm the upstream maintainer / developer of the server, cli- and android clients.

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
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/531140
base-commit: 84625eceb7d6b9b341945a0a742a1710cd029281
