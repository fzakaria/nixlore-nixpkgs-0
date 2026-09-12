From: "ismailkattakath" <ismailkattakath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mermaid-ascii: init at 1.6.1
Date: Sat, 12 Sep 2026 15:51:28 +0000
Message-ID: <562626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562626
X-GitHub-Login: ismailkattakath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Render Mermaid `graph`/flowchart definitions as ASCII or Unicode box-drawing art in the terminal — useful for diagrams in plain-text files, code comments, and TUIs where an image renderer is not available.

Upstream: https://github.com/AlexanderGrooff/mermaid-ascii (MIT, ~1.5k stars, actively maintained)

The CLI exposes no `--version` flag, so `passthru.tests.render` does a functional check instead: it renders a two-node graph and asserts both labels and a connecting arrow reach stdout.

## Things done

- Built on platform(s)
  - [x] aarch64-darwin
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
- [x] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - `passthru.tests.render` builds and passes
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` — n/a, new leaf package with no dependents
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] 25.11 Release Notes (or backporting 25.05 Release notes) — not applicable
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/562626
base-commit: a1f4c11835cd713876fcfc68fc658dee5cefce60
