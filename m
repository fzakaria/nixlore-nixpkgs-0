From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sciform: 0.39.0 -> 0.39.1
Date: Wed, 17 Sep 2025 04:27:15 +0000
Message-ID: <443653.patch.ee41d999ccec@nixpkgs.nixlore.dev>
In-Reply-To: <443653@nixpkgs.nixlore.dev>
References: <443653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443653/commits/ee41d999ccec8db45b1f46a30190745d9411c8b6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sciform/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sciform/default.nix b/pkgs/development/python-modules/sciform/default.nix
index 05ae99ab2e89..89814db6c994 100644
--- a/pkgs/development/python-modules/sciform/default.nix
+++ b/pkgs/development/python-modules/sciform/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "sciform";
-  version = "0.39.0";
+  version = "0.39.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jagerber48";
     repo = "sciform";
     tag = version;
-    hash = "sha256-5rgTnvckR9bGDgcVZEie+swpc5MEwKQuFHa7zvHiqr8=";
+    hash = "sha256-t43v3xnZap6NayzqBVvw2PzPzHZ5QPSEO5aRzS8AKKE=";
   };
 
   build-system = [
