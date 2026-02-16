From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: remove executable bit from .nix files
Date: Mon, 16 Feb 2026 22:28:45 +0000
Message-ID: <491190.patch.96ab990e911b@nixpkgs.nixlore.dev>
In-Reply-To: <491190@nixpkgs.nixlore.dev>
References: <491190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491190/commits/96ab990e911baaf97808109f45d4cce435d765d6
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These files have the executable bit set but no shebang line,
which will be flagged by nixpkgs-vet NPV-145.
---
 nixos/modules/services/networking/speedify.nix | 0
 pkgs/by-name/ro/roc/package.nix                | 0
 pkgs/by-name/sp/speedify/package.nix           | 0
 3 files changed, 0 insertions(+), 0 deletions(-)
 mode change 100755 => 100644 nixos/modules/services/networking/speedify.nix
 mode change 100755 => 100644 pkgs/by-name/ro/roc/package.nix
 mode change 100755 => 100644 pkgs/by-name/sp/speedify/package.nix

diff --git a/nixos/modules/services/networking/speedify.nix b/nixos/modules/services/networking/speedify.nix
old mode 100755
new mode 100644
diff --git a/pkgs/by-name/ro/roc/package.nix b/pkgs/by-name/ro/roc/package.nix
old mode 100755
new mode 100644
diff --git a/pkgs/by-name/sp/speedify/package.nix b/pkgs/by-name/sp/speedify/package.nix
old mode 100755
new mode 100644
