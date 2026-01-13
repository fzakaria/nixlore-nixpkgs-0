From: "gusjengis" <gusjengis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] hyprlog v0.1.0
Date: Tue, 13 Jan 2026 23:23:30 +0000
Message-ID: <479859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479859
X-GitHub-Login: gusjengis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Changes to repo
I added package for a hyprland activity logger I made. The only thing I had to do that you may object to is I had to use a newer version of cargo than is currently standard. One of my dependencies needed the edition 2024 feature, so to make the program build I requested version 1.92.0 of cargo. I'm sure any version of cargo that supports the 2024 edition of rust would work, I just went with the version that I had installed locally. It is a stable release, so I trust that version of cargo to work, but if you for some reason want a different version let me know. 
Otherwise, this is tested working on my x86_64 desktop and my aarch64 Asahi Linux Macbook. I think this is okay to merge, but this is my first time contributing to nixpkgs or making a package.nix file. Looking forward to your feedback and getting this merged.


## Description of package
This package installs two binaries. The first is hyprlogd, which is a daemon that records changes in window focus in csv files. The second is hyprlog, which is a CLI that reads these CSV files and generates a report of activity for some given interval. I've been using this for a while and it seems to be reliable and functional enough to release. I'd like to update it later with slightly more detailed tracking and a TUI interface.

[hyprlog repo](https://github.com/gusjengis/hyprlog)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/479859
base-commit: 63f6f2e6e3441b2558403d817c63e8a077b4e21f
