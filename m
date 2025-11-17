From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] podman: use `systemdMinimal`, {crun,conmon}: minor cleanup
Date: Mon, 17 Nov 2025 09:52:45 +0000
Message-ID: <462533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462533
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nix path-info -Sh ./result.conmon.old
/nix/store/3axaghvgxwpabw2vsm3rsc5sbnk4pak7-conmon-2.1.13        187.6 MiB
❯ nix path-info -Sh ./result.conmon.new
/nix/store/nmk7lvjcaqzwizv652a9lhpknmdqwqs7-conmon-2.1.13         84.9 MiB

❯ nix path-info -Sh ./result.crun.old
/nix/store/pnac5frbfbyivwyhbacasb1bg2mm2nnr-crun-1.24    318.9 MiB
❯ nix path-info -Sh ./result.crun.new
/nix/store/59l453gsrp50zry736b3izwgd1iyqs5g-crun-1.24    239.6 MiB

❯ nix path-info -Sh ./result.podman.old
/nix/store/v0hfz5idlmz1axzs6i3syzvmjgjhxjp1-podman-5.7.0         483.5 MiB
❯ nix path-info -Sh ./result.podman.new
/nix/store/p9gx403n403za3pwvhixls2gfwzydn2z-podman-5.7.0         428.4 MiB
```
## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/462533
base-commit: 966a6d11ecec13f609209c692529f415e31014cd
