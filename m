From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.rns: add `drupol` as maintainer
Date: Tue, 09 Jun 2026 12:17:43 +0000
Message-ID: <529908.patch.e4f3cd6cc3e7@nixpkgs.nixlore.dev>
In-Reply-To: <529908@nixpkgs.nixlore.dev>
References: <529908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529908/commits/e4f3cd6cc3e78b1d173f5f5a4b4498308bb30903
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rns/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/rns/default.nix b/pkgs/development/python-modules/rns/default.nix
index 81b59755d7c4..d2254cd71709 100644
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
