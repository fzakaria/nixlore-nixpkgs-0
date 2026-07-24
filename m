From: "DanielTallon" <DanielTallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kenku-fm: init at 1.5.5
Date: Fri, 24 Jul 2026 15:00:03 +0000
Message-ID: <545261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545261
X-GitHub-Login: DanielTallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation for this change
This adds `kenku-fm`, a tool for playing music over a discord channel.
This resolves stale issue #259472 by using the binary `.deb` distribution to avoid non-reproducible hash errors with the proprietary Castlabs Electron dependency.

## Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS)
- [x] Built on platform(s): x86_64-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)
- [x] Added myself to `maintainers/maintainer-list.nix`
- [x] Package is marked `unfree` (requires `allowUnfree = true`)

## Notes
- This package includes proprietary DRM components.
- The `--no-sandbox` flag is added by default to ensure functionality.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/545261
base-commit: ffd30adc5ee89421ea52815312be452c977aa886
