From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] buzz-cli: add kleinbem as co-maintainer
Date: Sat, 03 Oct 2026 01:35:57 +0000
Message-ID: <569636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569636
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds @kleinbem as co-maintainer of `buzz-cli`, alongside @sebfried. I'm packaging the other Buzz components from the same source tree (relay with its NixOS module, desktop, agent, dev-mcp, git-credential-nostr, git-sign-nostr), and they'll share `buzz-cli`'s source.

Two commits, per the maintainer conventions: `maintainers: add kleinbem`, then the `buzz-cli` change.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- [x] Tested basic functionality of all binary files (`./result/bin/buzz`).
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

*Prepared with Claude Code (claude-opus-5-5); the commits carry `Assisted-by:` trailers.*

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy

---
GitHub: https://github.com/NixOS/nixpkgs/pull/569636
base-commit: d4431df21970a4043bebb94bd46fca0f518d1fda
