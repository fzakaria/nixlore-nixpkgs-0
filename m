From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ufo2ft: 3.9.0 -> 3.9.1
Date: Fri, 09 Oct 2026 14:16:12 +0000
Message-ID: <572139.patch.360e8e61fce8@nixpkgs.nixlore.dev>
In-Reply-To: <572139@nixpkgs.nixlore.dev>
References: <572139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572139/commits/360e8e61fce83bb766e0f23454bc70d5cd2cb311
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ufo2ft/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ufo2ft/default.nix b/pkgs/development/python-modules/ufo2ft/default.nix
index 0b38a303b8a1..7363fd85fdc1 100644
--- a/pkgs/development/python-modules/ufo2ft/default.nix
+++ b/pkgs/development/python-modules/ufo2ft/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ufo2ft";
-  version = "3.9.0";
+  version = "3.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googlefonts";
     repo = "ufo2ft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-McMhpGIvQHpsOe3jza6E3b72cKiY8gr8W9OY2Mg9JvE=";
+    hash = "sha256-0IXOWUEoQY+QJHJDR3YR86+OkO3pIdGYUfQSt+SF80I=";
   };
 
   build-system = [
