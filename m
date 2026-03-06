From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tinyhtml5: 2.0.0 -> 2.1.0
Date: Fri, 06 Mar 2026 15:23:30 +0000
Message-ID: <497250.patch.3ca130162fc3@nixpkgs.nixlore.dev>
In-Reply-To: <497250@nixpkgs.nixlore.dev>
References: <497250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497250/commits/3ca130162fc391513fdb85859f745066f6c23ad7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tinyhtml5/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tinyhtml5/default.nix b/pkgs/development/python-modules/tinyhtml5/default.nix
index 3907abc36054..215c97897208 100644
--- a/pkgs/development/python-modules/tinyhtml5/default.nix
+++ b/pkgs/development/python-modules/tinyhtml5/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "tinyhtml5";
-  version = "2.0.0";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "CourtBouillon";
     repo = "tinyhtml5";
     tag = version;
-    hash = "sha256-8OKZAQyFMoICcln6XxTE9MHivXaW8pBVC6n+hbriIoU=";
+    hash = "sha256-PSDlCLPK3JVMq5dyt6xzNb4xx3F8Jwf8HAgYLKoXH+E=";
   };
 
   build-system = [
