From: "FelixLusseau" <FelixLusseau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [Backport release-25.11] dcv: init at 0.3.1
Date: Sun, 01 Feb 2026 11:47:56 +0000
Message-ID: <485907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485907
X-GitHub-Login: FelixLusseau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0706b85cf06c3734d9ab45a379b164093bd93c00)

Related to : https://github.com/NixOS/nixpkgs/pull/483145

>
>
> Adding the `dcv` package that is a TUI (Terminal User Interface) tool for monitoring Docker containers and Docker Compose applications and FelixLusseau as a maintainer.
> Homepage : https://github.com/tokuhirom/dcv
>
> ## Things done
>
>
>
> - Built on platform:
>   - [x] x86_64-linux
>   - [ ] aarch64-linux
>   - [ ] x86_64-darwin
>   - [ ] aarch64-darwin
> - Tested, as applicable:
>   - [ ] [NixOS tests] in [nixos/tests].
>   - [ ] [Package tests] at `passthru.tests`.
>   - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
> - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
> - [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
> - Nixpkgs Release Notes
>   - [ ] Package update: when the change is major or breaking.
> - NixOS Release Notes
>   - [x] Module addition: when adding a new NixOS module.
>   - [ ] Module update: when the change is significant.
> - [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
>
> [NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
> [Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
> [nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
>
> [CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
> [lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
> [maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
> [nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
> [pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
> [pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/485907
base-commit: ae864b745308e14e7599452d687a3c33147e8cd8
