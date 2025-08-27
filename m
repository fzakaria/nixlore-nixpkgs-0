From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] python-qt: adopt
Date: Wed, 27 Aug 2025 13:25:23 +0000
Message-ID: <437521.patch.0ea7f722dd93@nixpkgs.nixlore.dev>
In-Reply-To: <437521@nixpkgs.nixlore.dev>
References: <437521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437521/commits/0ea7f722dd9323a9a9f1dc8d819515e752d4c9b6
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/python-qt/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/python-qt/default.nix b/pkgs/development/libraries/python-qt/default.nix
index e9d0bbdf9e1d..9c839431b407 100644
--- a/pkgs/development/libraries/python-qt/default.nix
+++ b/pkgs/development/libraries/python-qt/default.nix
@@ -111,7 +111,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://mevislab.github.io/pythonqt/";
     license = lib.licenses.lgpl21;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ hlolli ];
+    maintainers = with lib.maintainers; [
+      hlolli
+      nim65s
+    ];
     # ref. https://github.com/MeVisLab/pythonqt/issues/276
     broken = stdenv.hostPlatform.isDarwin && qt6Support;
   };
