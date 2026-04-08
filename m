From: "Gaute Ravndal" <gaute.ravndal@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.drivelib: remove gravndal from maintainers
Date: Wed, 08 Apr 2026 14:55:55 +0000
Message-ID: <507966.patch.7099e93a911b@nixpkgs.nixlore.dev>
In-Reply-To: <507966@nixpkgs.nixlore.dev>
References: <507966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507966/commits/7099e93a911ba81753f8138a8d6ac1f758870b2e
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/drivelib/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/drivelib/default.nix b/pkgs/development/python-modules/drivelib/default.nix
index ae459762e0e9..56074e81d13d 100644
--- a/pkgs/development/python-modules/drivelib/default.nix
+++ b/pkgs/development/python-modules/drivelib/default.nix
@@ -50,6 +50,6 @@ buildPythonPackage rec {
     description = "Easy access to the most common Google Drive API calls";
     homepage = "https://github.com/Lykos153/python-drivelib";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ gravndal ];
+    maintainers = [ ];
   };
 }
