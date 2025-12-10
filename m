From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.shiboken6: set meta.mainProgram
Date: Wed, 10 Dec 2025 11:19:39 +0000
Message-ID: <469558.patch.2644c51be9bd@nixpkgs.nixlore.dev>
In-Reply-To: <469558@nixpkgs.nixlore.dev>
References: <469558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469558/commits/2644c51be9bd32da31e1f6206bd5659cfa483137
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/shiboken6/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/shiboken6/default.nix b/pkgs/development/python-modules/shiboken6/default.nix
index 0267a3ad2974..4d0f1af1243f 100644
--- a/pkgs/development/python-modules/shiboken6/default.nix
+++ b/pkgs/development/python-modules/shiboken6/default.nix
@@ -77,5 +77,6 @@ stdenv'.mkDerivation (finalAttrs: {
     changelog = "https://code.qt.io/cgit/pyside/pyside-setup.git/tree/doc/changelogs/changes-${finalAttrs.version}?h=v${finalAttrs.version}";
     maintainers = [ ];
     platforms = lib.platforms.all;
+    mainProgram = "shiboken6";
   };
 })
