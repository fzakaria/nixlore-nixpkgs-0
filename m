From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] python3Packages.ultralytics: remove obsolete `badPlatforms`
Date: Wed, 15 Jul 2026 07:56:49 +0000
Message-ID: <542144.patch.45dbd8bdbd86@nixpkgs.nixlore.dev>
In-Reply-To: <542144@nixpkgs.nixlore.dev>
References: <542144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542144/commits/45dbd8bdbd86d7dd739e8261fae06fe1f09762cf
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ultralytics/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/ultralytics/default.nix b/pkgs/development/python-modules/ultralytics/default.nix
index 027e5a9639b9..b4ab1b2b0d7a 100644
--- a/pkgs/development/python-modules/ultralytics/default.nix
+++ b/pkgs/development/python-modules/ultralytics/default.nix
@@ -138,9 +138,5 @@ buildPythonPackage (finalAttrs: {
       osbm
       mana-byte
     ];
-    badPlatforms = [
-      # Tests crash with:
-      # Fatal Python error: Segmentation fault for x86_64 Darwin in tests/python.py
-    ];
   };
 })
