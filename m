From: "smithtim" <smithtim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nokolexbor: init at 0.7.0
Date: Sat, 11 Apr 2026 09:45:56 +0000
Message-ID: <508922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508922
X-GitHub-Login: smithtim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `nokolexbor` 0.7.0 to `rubyPackages`.

[Nokolexbor](https://github.com/serpapi/nokolexbor) is a high-performance HTML5 parser for Ruby based on [Lexbor](https://github.com/lexbor/lexbor), with support for both CSS selectors and XPath. Its API is compatible with Nokogiri.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
  - No binaries; gem provides a shared library extension only. Verified CSS selector and XPath functionality in a nix-shell, and `ldd` shows no missing dependencies.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/508922
base-commit: 0d48975cf3cf588e820cad9d5c905fdcb35a2d4b
