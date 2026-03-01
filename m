From: "enderfare" <enderfare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] chronicler: init at 0.47.0
Date: Sun, 01 Mar 2026 22:00:13 +0000
Message-ID: <495625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495625
X-GitHub-Login: enderfare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This PR adds [Chronicler](https://github.com/mak-kirkland/chronicler), a worldbuilding application.

- Built from the official precompiled `.deb` package (version 0.47.0).
- Uses `autoPatchelfHook` and `wrapGAppsHook` to handle runtime dependencies and GTK integration.
- Tested locally with `nix-build -A chronicler` and verified that the application launches.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/manual/nixos/stable/options#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/manual/nix/stable/command-ref/conf-file#conf-sandbox) on non-NixOS)
- Built on platform(s)
   - [x] x86_64-linux
   - [ ] aarch64-linux
   - [ ] x86_64-darwin
   - [ ] aarch64-darwin
- [ ] For non-Linux: Is sandboxed correctly?
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` (note: this may not be necessary as it's a new package)
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/495625
base-commit: 622a5d777d19bb4ade085b44cc92f3b2fc84a77a
