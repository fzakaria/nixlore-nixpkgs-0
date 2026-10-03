From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.forbiddenfruit: fix license
Date: Sat, 03 Oct 2026 10:11:53 +0000
Message-ID: <569738.patch.370215ca427c@nixpkgs.nixlore.dev>
In-Reply-To: <569738@nixpkgs.nixlore.dev>
References: <569738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569738/commits/370215ca427c6a501f7b74ebd997413ef62ac753
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 .../python-modules/forbiddenfruit/default.nix          | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/forbiddenfruit/default.nix b/pkgs/development/python-modules/forbiddenfruit/default.nix
index bbc3dd2cb6ee..3082bf55e5ab 100644
--- a/pkgs/development/python-modules/forbiddenfruit/default.nix
+++ b/pkgs/development/python-modules/forbiddenfruit/default.nix
@@ -29,10 +29,12 @@ buildPythonPackage rec {
     description = "Patch python built-in objects";
     homepage = "https://github.com/clarete/forbiddenfruit";
     changelog = "https://github.com/clarete/forbiddenfruit/releases/tag/${version}";
-    license = with lib.licenses; [
-      mit
-      gpl3Plus
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        mit
+        gpl3Plus
+      ];
     maintainers = [ ];
   };
 }
