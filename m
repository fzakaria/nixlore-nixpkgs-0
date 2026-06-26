From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] lispPackages: Update cl-gtk4 and add new systems
Date: Fri, 26 Jun 2026 10:00:47 +0000
Message-ID: <535571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535571
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added new system

- gdk4
- gtk4.sourceview

Note that gtk4.webkit was and still is broken.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested by running:
  ```
  nix build .#sbcl.pkgs.cl-gtk4 .#sbcl.pkgs.cl-gtk4_dot_sourceview .#sbcl.pkgs.cl-gtk4_dot_adw .#sbcl.pkgs.cl-gdk4
  ```
- [ ] Ran `nixpkgs-review` on this PR.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/535571
base-commit: f93d3806b64298ea3616bace2fbe99ec179849a5
