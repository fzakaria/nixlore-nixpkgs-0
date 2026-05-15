From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.limnoria: 2026.5.8 -> 2026.12.4
Date: Fri, 15 May 2026 18:30:35 +0000
Message-ID: <520584.patch.13adb0fb98ff@nixpkgs.nixlore.dev>
In-Reply-To: <520584@nixpkgs.nixlore.dev>
References: <520584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520584/commits/13adb0fb98ff72f1b42a6fbc3e654fb0ec8cbf62
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/limnoria/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/limnoria/default.nix b/pkgs/development/python-modules/limnoria/default.nix
index 6f476bed7fcd..35b58c6d62d5 100644
--- a/pkgs/development/python-modules/limnoria/default.nix
+++ b/pkgs/development/python-modules/limnoria/default.nix
@@ -16,12 +16,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "limnoria";
-  version = "2026.5.8";
+  version = "2026.12.4";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-rJzXMC98+SNQlNnkdMK/YL7jln0UYL57rmzHQetUrvk=";
+    hash = "sha256-TZxKHcrAHQRFdnMA1E9kHLfBW2yKoJnlHzl3A4pHLZU=";
   };
 
   postPatch = ''
