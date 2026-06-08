From: "BeLeap" <BeLeap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] kmp-lsp: init at 0.20.0
Date: Mon, 08 Jun 2026 05:48:06 +0000
Message-ID: <529396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529396
X-GitHub-Login: BeLeap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- Built on platform(s)
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [x] sandbox = relaxed
  - [ ] sandbox = true
- [x] Tested, as applicable:
  - `nix-build -A kmp-lsp --no-out-link`
  - `nix-build lib/tests/maintainers.nix --no-out-link`
  - `nix-instantiate -A kmp-lsp`
- [x] Package builds and executes basic test suite
- [x] Maintainer information is valid

## Notes

Adds kmp-lsp, a fast low-memory LSP server for Kotlin, Java, and Swift.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/529396
base-commit: 42d9acd643f67941acc78d3462e98ad55cd4da70
