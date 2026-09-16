From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.print-color: 0.4.7 -> 0.4.8
Date: Wed, 16 Sep 2026 16:55:15 +0000
Message-ID: <563965.patch.813c5a54eaff@nixpkgs.nixlore.dev>
In-Reply-To: <563965@nixpkgs.nixlore.dev>
References: <563965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563965/commits/813c5a54eaff4c5a4a5125f951a3b0fb0f8086df
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/print-color/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/print-color/default.nix b/pkgs/development/python-modules/print-color/default.nix
index 245d0c369d54..2b876e3e5a8f 100644
--- a/pkgs/development/python-modules/print-color/default.nix
+++ b/pkgs/development/python-modules/print-color/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "print-color";
-  version = "0.4.7";
+  version = "0.4.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "xy3";
     repo = "print-color";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bVmJiRFYThAwNz25DKvBl1k1mdqwQ5FB2vuaYvuf4kg=";
+    hash = "sha256-WzWButpFc+YHQNjd7+t5MHgAa8W9nSyWfTCd9zmnD6s=";
   };
 
   build-system = [ setuptools ];
