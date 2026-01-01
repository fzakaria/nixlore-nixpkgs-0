From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.blessed: 1.25-unstable-2025-12-05 -> 1.25
Date: Thu, 01 Jan 2026 20:36:35 +0000
Message-ID: <476023.patch.8b765a97c066@nixpkgs.nixlore.dev>
In-Reply-To: <476023@nixpkgs.nixlore.dev>
References: <476023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476023/commits/8b765a97c06693370d9921285390a7401df88ef4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/blessed/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/blessed/default.nix b/pkgs/development/python-modules/blessed/default.nix
index 82c357dfdb8a..da99bf9481f1 100644
--- a/pkgs/development/python-modules/blessed/default.nix
+++ b/pkgs/development/python-modules/blessed/default.nix
@@ -14,7 +14,7 @@
 buildPythonPackage {
   pname = "blessed";
   # We need https://github.com/jquast/blessed/pull/311 to fix 3.13
-  version = "1.25-unstable-2025-12-05";
+  version = "1.25";
   pyproject = true;
 
   src = fetchFromGitHub {
