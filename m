From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aioptdevices: 2026.07.1 -> 2026.11.1
Date: Wed, 18 Nov 2026 06:26:06 +0000
Message-ID: <589771.patch.9373b8e2f82f@nixpkgs.nixlore.dev>
In-Reply-To: <589771@nixpkgs.nixlore.dev>
References: <589771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589771/commits/9373b8e2f82f1ee9934b4cd4a15116822936a88f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python3Packages.aioptdevices: adjust tag
---
 pkgs/development/python-modules/aioptdevices/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/aioptdevices/default.nix b/pkgs/development/python-modules/aioptdevices/default.nix
index 6789e382200b..3352260fe327 100644
--- a/pkgs/development/python-modules/aioptdevices/default.nix
+++ b/pkgs/development/python-modules/aioptdevices/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioptdevices";
-  version = "2026.07.1";
+  version = "2026.11.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ParemTech-Inc";
     repo = "aioptdevices";
-    tag = "v2026.07.1";
-    hash = "sha256-6vF64lmPSU95YpkrqNh5jAWnoUHZqXn7WK9xtc4sKs8=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-/w/tbqPqGWTm4OX9mkkqsn3XaL0ocd380JDNo6z1PKQ=";
   };
 
   postPatch = ''
