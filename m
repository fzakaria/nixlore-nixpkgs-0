From: "maninalift" <maninalift@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] decent-sampler: Add expat to tagetPkgs, fix #534590
Date: Wed, 24 Jun 2026 09:15:31 +0000
Message-ID: <534871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534871
X-GitHub-Login: maninalift
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added `expat` to the `targetPkgs` making the shared object reachable by the VST plugin. 

## Things done

This is a very minor change and my first pull-request. Any help in improving it is welcome as I'm a bit overwhelmed by all of the information.

I have tested this change locally, and it resolves #534590.

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/534871
base-commit: 498728881dcddf771a281b1872c0a99871203605
