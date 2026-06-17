From: "tillnelown" <tillnelown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/fcgiwrap: Misleading error in fastcgi module
Date: Wed, 17 Jun 2026 13:25:39 +0000
Message-ID: <532668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532668
X-GitHub-Login: tillnelown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/1fbad9f3afcdd4621b84120c22404ea4e310485d/nixos/modules/services/web-servers/fcgiwrap.nix#L130

This error is misleading, it should say "Socket group is required for the UNIX socket type.".

Same with
https://github.com/NixOS/nixpkgs/blob/1fbad9f3afcdd4621b84120c22404ea4e310485d/nixos/modules/services/web-servers/fcgiwrap.nix#L138

"Socket group can only be set for the UNIX socket type."

---
GitHub: https://github.com/NixOS/nixpkgs/issues/532668
