From: "valeninki" <valeninki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] netui: init at 0.1.0
Date: Thu, 17 Sep 2026 15:06:39 +0000
Message-ID: <564249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564249
X-GitHub-Login: valeninki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds netui 0.1.0, a TUI network manager for IWD,
systemd-networkd, and systemd-resolved.

Upstream release: https://github.com/valeninki/netui/releases/tag/v0.1.0  
Homepage: https://github.com/valeninki/netui

## Things done

- [x] Built on Linux with `nix-build -A netui`
- [x] Ran 13 upstream tests
- [x] Verified terminal execution through a pseudo-terminal launch and quit check
- [x] Formatted with `nixfmt-rfc-style`
- [x] Ran `maintainers/scripts/check-by-name.sh master .`
- [x] Completed `nixpkgs-review wip`
- [x] Added and verified the `valeninki` maintainer entry
- [x] Restricted the package to `lib.platforms.linux`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/564249
base-commit: 3ac40df98525778ba4efddd5534a73c164adfa8b
