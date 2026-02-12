From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ocamlPackages: disable auto update for extlib-1-7-7 and luv
Date: Thu, 12 Feb 2026 01:06:51 +0000
Message-ID: <489600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489600
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable nixpkgs-update auto updates for two OCaml packages:

- **ocamlPackages.extlib-1-7-7**: versioned attribute that should not be updated
- **ocamlPackages.luv**: haxe depends on specific version of luv

Closes https://github.com/NixOS/nixpkgs/pull/294917
Closes https://github.com/NixOS/nixpkgs/pull/307255

---
GitHub: https://github.com/NixOS/nixpkgs/pull/489600
base-commit: 371660f474c75a1404ce791ded9dd7866c9f6920
