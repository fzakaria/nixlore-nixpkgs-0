From: "EllianCarlos" <EllianCarlos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mnemon: init at 0.2.14
Date: Sat, 15 Aug 2026 03:38:06 +0000
Message-ID: <552871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552871
X-GitHub-Login: EllianCarlos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mnemon is an LLM-supervised persistent memory daemon for AI agents (graph-based recall, cross-session knowledge). 

Homepage: https://github.com/mnemon-dev/mnemon

Add `pkgs.mnemon` built in go from source (Apache-2.0). Should support `x86_64-linux`, `aarch64-linux` and `aarch64-darwin`, although it was only tested in `x86_64-linux`.

## AI usage

On later version of this PR, AI (claude-code with Sonnet 5) was used to resolve conflicts between my fork branch and the master branch in nixpkgs, but all the code changes were done by me. The conflicts ended-up being corrected by just redoing the code changes rebasing to a parent commit, which was done by myself because the agent failed to do that also.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/552871
base-commit: d540d0ec366091b3c25a95408f4c82bc94b70f61
