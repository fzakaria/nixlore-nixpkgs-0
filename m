From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-aidot: 0.3.53 -> 0.3.54b4
Date: Mon, 08 Jun 2026 12:45:08 +0000
Message-ID: <529513.patch.0d4d2c5285bd@nixpkgs.nixlore.dev>
In-Reply-To: <529513@nixpkgs.nixlore.dev>
References: <529513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529513/commits/0d4d2c5285bd8055e7c5fde865c2aab061ff5268
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-aidot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-aidot/default.nix b/pkgs/development/python-modules/python-aidot/default.nix
index 49932bc68d0e..257268233044 100644
--- a/pkgs/development/python-modules/python-aidot/default.nix
+++ b/pkgs/development/python-modules/python-aidot/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-aidot";
-  version = "0.3.53";
+  version = "0.3.54b4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AiDot-Development-Team";
     repo = "python-AiDot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Wo3eadMg1HxMjoGpiDSUImw36qN3zC5QrIAaEwdvbS8=";
+    hash = "sha256-BZB3zEZCPG52BiOj3b/i4ckCR8IZjxoob+M2ESrhAhI=";
   };
 
   build-system = [ setuptools ];
