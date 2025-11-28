From: "ManUtopiK" <ManUtopiK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] webcamize: init at 2.0.1
Date: Fri, 28 Nov 2025 22:25:47 +0000
Message-ID: <466081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466081
X-GitHub-Login: ManUtopiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# webcamize: init at 2.0.1

This PR adds [webcamize](https://github.com/cowtoolz/webcamize), a tool that allows you to use (almost) any camera as a webcam on Linux.

**What is webcamize?**

Webcamize enables you to use basically any modern camera as a webcam on Linux—DSLRs, mirrorless cameras, camcorders, point-and-shoots, and even some smartphones/tablets. It also gets many webcams that don't work out of the box on Linux up and running.

**Features:**
- Uses libgphoto2 to support a wide range of cameras
- Converts camera output to v4l2loopback virtual webcam
- Simple command-line interface
- Automatic camera detection

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) in [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests).
  - [ ] [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) at `passthru.tests`.
  - [ ] Tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test) for functions and "core" functionality.
- [ ] Ran [nixpkgs-review](https://github.com/Mic92/nixpkgs-review#usage) on this PR.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.

---

**Note:** This is my first contribution to nixpkgs. I've also added myself to the maintainer list in a separate commit as per the contribution guidelines.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/466081
base-commit: 7b6c5738c6d9a5f39ae2e928a37178932f0b0361
