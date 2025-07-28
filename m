From: "StrangeGirlMurph" <StrangeGirlMurph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/networkmanager: add `with pkgs; ` to example plugins
Date: Mon, 28 Jul 2025 10:55:13 +0000
Message-ID: <429056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429056
X-GitHub-Login: StrangeGirlMurph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just added a tiny `with pkgs; ` to the networking.networkmanager.plugins example to make a bit easier to understand. Similar to how the `with pkgs; ` is part of basically all other examples like https://github.com/NixOS/nixpkgs/blob/76efb9f313b326ed24dfae33ff0496a6df370e5a/nixos/modules/services/printing/cupsd.nix#L337

---
GitHub: https://github.com/NixOS/nixpkgs/pull/429056
base-commit: f7dbd6aa9f3247b171a3d2544fad23410504ddee
