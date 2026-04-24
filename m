From: "FraioVeio" <FraioVeio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] anydesk: add missing aarch64 dependencies (wayland, libepoxy, libxkbcommon) and package update
Date: Fri, 24 Apr 2026 09:47:25 +0000
Message-ID: <513039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513039
X-GitHub-Login: FraioVeio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The aarch64 binary of AnyDesk requires wayland, libepoxy and libxkbcommon,
which are not present in the x86_64 binary. Without these the package failed
to start on aarch64-linux. Also added myself as maintainer.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
- Tested, as applicable:
  - [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/513039
base-commit: ab0110b942cd5578e0e3582116fbcdebe0670c6a
