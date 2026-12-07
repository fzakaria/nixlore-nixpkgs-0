From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linecast: 2.9.2 -> 2.14.1
Date: Mon, 07 Dec 2026 18:37:49 +0000
Message-ID: <598876.patch.d7cfde3cb230@nixpkgs.nixlore.dev>
In-Reply-To: <598876@nixpkgs.nixlore.dev>
References: <598876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598876/commits/d7cfde3cb23013c073ef265c6f46dc6802bb058c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linecast/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/linecast/package.nix b/pkgs/by-name/li/linecast/package.nix
index 497acd864d87..16d1298682ca 100644
--- a/pkgs/by-name/li/linecast/package.nix
+++ b/pkgs/by-name/li/linecast/package.nix
@@ -9,14 +9,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "linecast";
-  version = "2.9.2";
+  version = "2.14.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ashuttl";
     repo = "linecast";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/+LPNmfpLvAPC6xxQRXx/rOrcpZixyCJ/VCvKW9hI18=";
+    hash = "sha256-xdQNz5dPXD5EYQsIHRDvc0xRksDkMnRBCxXow1EqU6g=";
   };
 
   build-system = [
