From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.rns: add `drupol` as maintainer
Date: Wed, 10 Jun 2026 06:03:47 +0000
Message-ID: <530232.patch.283bbd2cccd8@nixpkgs.nixlore.dev>
In-Reply-To: <530232@nixpkgs.nixlore.dev>
References: <530232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530232/commits/283bbd2cccd8db46c902961a656bf7abc813c3e6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e4f3cd6cc3e78b1d173f5f5a4b4498308bb30903)
---
 pkgs/development/python-modules/rns/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/rns/default.nix b/pkgs/development/python-modules/rns/default.nix
index 16321b419863..6d06acd71e19 100644
--- a/pkgs/development/python-modules/rns/default.nix
+++ b/pkgs/development/python-modules/rns/default.nix
@@ -53,6 +53,7 @@ buildPythonPackage (finalAttrs: {
     # https://github.com/markqvist/Reticulum/blob/master/LICENSE
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [
+      drupol
       fab
       qbit
     ];
