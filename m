From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cachix on darwin
Date: Fri, 14 Nov 2025 18:02:04 +0000
Message-ID: <461651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461651
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cachix` now fails to link libnixexpr on *-darwin:
 https://hydra.nixos.org/build/313304807/nixlog/2/tail
 https://hydra.nixos.org/build/313304803/nixlog/2/tail

This is currently blocking the `nixpkgs-unstable` channel.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/461651
