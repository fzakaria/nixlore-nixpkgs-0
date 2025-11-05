From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: mark as broken on darwin (last successful Hydra build in 2023)
Date: Wed, 05 Nov 2025 11:50:20 +0000
Message-ID: <458798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458798
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- https://github.com/NixOS/nixpkgs/issues/457852

Actions Taken:
- Identified Darwin builds on Hydra that were last successful in 2023.
- Checked each identified build to see if it currently has any open Pull Requests.
- Verified whether the failures for these builds are due to being outdated.
```
cccc
cpp-ipfs-http-client
doomseeker
gforth
glew110
glicol-cli
gloox
gtkgnutella
irrlicht
l-smash
pmenu
xchainkeys
yaegi
```
Given how cryptic and niche the troubleshooting for Darwin failures can be, and considering the extended period these builds have been failing, this PR marks them as broken.

This action is necessary to conserve compute resources and avoid further waste on inevitable build failures.

Hydra logs:
https://hydra.nixos.org/job/nixpkgs/trunk/gtkgnutella.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/gtkgnutella.aarch64-darwin

https://hydra.nixos.org/job/nixpkgs/trunk/cccc.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/cccc.aarch64-darwin

https://hydra.nixos.org/job/nixpkgs/trunk/cpp-ipfs-http-client.x86_64-darwin

https://hydra.nixos.org/job/nixpkgs/trunk/doomseeker.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/doomseeker.aarch64-darwin

https://hydra.nixos.org/job/nixpkgs/trunk/gforth.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/gforth.aarch64-darwin (already marked as broken)

https://hydra.nixos.org/job/nixpkgs/trunk/glew110.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/glew110.aarch64-darwin

https://hydra.nixos.org/job/nixpkgs/trunk/glicol-cli.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/glicol-cli.aarch64-darwin

https://hydra.nixos.org/job/nixpkgs/trunk/gloox.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/gloox.aarch64-darwin

https://hydra.nixos.org/job/nixpkgs/trunk/irrlicht.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/irrlicht.aarch64-darwin

https://hydra.nixos.org/job/nixpkgs/trunk/l-smash.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/l-smash.aarch64-darwin

https://hydra.nixos.org/job/nixpkgs/trunk/pmenu.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/pmenu.aarch64-darwin

https://hydra.nixos.org/job/nixpkgs/trunk/yaegi.x86_64-darwin

https://hydra.nixos.org/job/nixpkgs/trunk/xchainkeys.x86_64-darwin
https://hydra.nixos.org/job/nixpkgs/trunk/xchainkeys.aarch64-darwin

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
GitHub: https://github.com/NixOS/nixpkgs/pull/458798
base-commit: 76dd45a7facb6802392df9c800950b4765e7dd09
