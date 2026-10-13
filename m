From: "qam1s" <qam1s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] niri-punto: init at 0.3.11
Date: Tue, 13 Oct 2026 14:35:50 +0000
Message-ID: <573614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573614
X-GitHub-Login: qam1s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add niri-punto, a keyboard layout corrector daemon for the niri Wayland compositor.

Upstream: https://github.com/qam1s/niri-punto

Things done:
- [x] Built on x86_64-linux (263 tests pass via buildRustPackage checkPhase)
- [x] Verified binary runs: `niri-punto version` prints 0.3.11
- [x] Verified Nix behavior: nix-built binary refuses `update` with 'files belong to the package'
- [x] Verified postInstall: udev rule in lib/udev/rules.d, user unit in lib/systemd/user with substituted ExecStart
- [x] nixfmt check passes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/573614
base-commit: 8383268702fc1a61577557495b7c46361fc1b98f
