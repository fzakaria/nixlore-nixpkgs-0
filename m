From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fromager: 0.104.0 -> 0.105.0
Date: Wed, 02 Dec 2026 15:18:31 +0000
Message-ID: <596666.patch.d5136b7cd61a@nixpkgs.nixlore.dev>
In-Reply-To: <596666@nixpkgs.nixlore.dev>
References: <596666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596666/commits/d5136b7cd61aac6655cd2f5babfa24435d320710
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/fromager/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/fromager/package.nix b/pkgs/by-name/fr/fromager/package.nix
index 34a2e4defa43..941c3ba9648a 100644
--- a/pkgs/by-name/fr/fromager/package.nix
+++ b/pkgs/by-name/fr/fromager/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "fromager";
-  version = "0.104.0";
+  version = "0.105.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-wheel-build";
     repo = "fromager";
     tag = finalAttrs.version;
-    hash = "sha256-2KfWEM+ij2f6Nx6cEIPzgDDxvjIPu0b+7RH8YDOLlX0=";
+    hash = "sha256-RTu0wjfO5o1ByjNMK5YllqW9eg/dI62H6GRSEBbZ9tg=";
   };
 
   build-system = with python3Packages; [
