From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/22] python3Packages.craft-grammar: update maintainers list
Date: Thu, 11 Sep 2025 08:50:42 +0000
Message-ID: <441995.patch.14bf79e0adb0@nixpkgs.nixlore.dev>
In-Reply-To: <441995@nixpkgs.nixlore.dev>
References: <441995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441995/commits/14bf79e0adb0e26a6ab7d207be22ff70a6040bb2
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/craft-grammar/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/craft-grammar/default.nix b/pkgs/development/python-modules/craft-grammar/default.nix
index a464fd1f15d3..3d64cc99911a 100644
--- a/pkgs/development/python-modules/craft-grammar/default.nix
+++ b/pkgs/development/python-modules/craft-grammar/default.nix
@@ -51,7 +51,11 @@ buildPythonPackage rec {
     homepage = "https://github.com/canonical/craft-grammar";
     changelog = "https://github.com/canonical/craft-grammar/releases/tag/${version}";
     license = lib.licenses.lgpl3Only;
-    maintainers = with lib.maintainers; [ jnsgruk ];
+    maintainers = with lib.maintainers; [
+      adhityaravi
+      bepri
+      dstathis
+    ];
     platforms = lib.platforms.linux;
   };
 }
