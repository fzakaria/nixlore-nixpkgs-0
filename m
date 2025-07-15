From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: doc: update references to `nixfmt-rfc-style` to simply `nixfmt`
Date: Tue, 15 Jul 2025 21:39:49 +0000
Message-ID: <425583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425583
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per https://github.com/NixOS/nixpkgs/pull/425068#discussion_r2205327324, now that the RFC-style nixfmt is stable we need to update references to `nixfmt-rfc-style` in public documentation to instead refer to `nixfmt`.

This should be done once users are unlikely to have a nixpkgs revision where `pkgs.nixfmt` still points to `pkgs.nixfmt-classic`. For reference, the `pkgs.nixfmt-rfc-style` alias will begin warning about its deprecation once 25.11 is marked as the "oldest supported version", i.e. after 26.05's release and 25.05 being marked "unmaintained".

Personally, I'd propose the docs be updated _before_ the warning comes into force; e.g. some time late into the 25.11 cycle or during the 26.05 cycle.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/425583
