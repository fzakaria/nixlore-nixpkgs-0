From: "YongDo-Hyun" <YongDo-Hyun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] meshmc: init at 7.0.1
Date: Mon, 13 Apr 2026 16:29:47 +0000
Message-ID: <509620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509620
X-GitHub-Login: YongDo-Hyun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would be happy to answer the questions in the survey you provided, if you consent:

> * Is the package ready for general use?
>   We don't want to include projects that are too immature or are going to be abandoned immediately.
>   In case of doubt, check with upstream.

It is ready for general use. MeshMC is a launcher that, while not a continuation of ProjT Launcher, is built on the experience gained from ProjT Launcher, is entirely based on MultiMC, and continues the MultiMC tradition.

> * Does the project have a clear license statement?
>    Remember that software is unfree by default (all rights reserved), and merely providing access to the source code does >    not imply its redistribution.
>    In case of doubt, ask upstream.

The project has an explicit license statement. It is licensed under the General Public License Version 3 and later, published by GNU in 2007.

> * How realistic is it that it will be used by other people?
>   It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small.
>   A good estimate is checking upstream issues and pull requests, or other software repositories.
>    * Library packages should have at least one dependent.
>      If possible, that dependent should be packaged in the same PR the library is added in, as a sanity check.
>      If it is not possible to package the dependent, a minimal test program should be added to `passthru.tests`.

There is an audience that will use it. My fellow Minecraft players, including myself, want to use this launcher.

> * Is the software actively maintained upstream?
>  Especially packages that are security-critical, rely on fast-moving dependencies, or affect data integrity should see regular maintenance.

> * Are you willing to maintain the package?
>   You should care enough about the package to be willing to keep it up and running for at least one complete Nixpkgs' release life-cycle.

Yes, it is officially being actively driven upstream by me.

>   * In case you are not able to maintain the package you wrote, you can seek someone to fill that role, effectively adopting the package.

I'm a Nix user myself, and I'm both a Minecraft player and developer. I'm willing to keep this package going.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/509620
base-commit: 81198865596f60d466dea59f50c6eeeeb95fc299
