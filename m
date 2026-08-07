From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] earthbuild: 0.8.17 -> 0.8.18
Date: Fri, 07 Aug 2026 14:56:27 +0000
Message-ID: <550201.patch.c1a67617d9e4@nixpkgs.nixlore.dev>
In-Reply-To: <550201@nixpkgs.nixlore.dev>
References: <550201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550201/commits/c1a67617d9e4ba4a718722b3de63954c8c298abd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/earthbuild/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ea/earthbuild/package.nix b/pkgs/by-name/ea/earthbuild/package.nix
index cc40c0ee1916..1fda67a43022 100644
--- a/pkgs/by-name/ea/earthbuild/package.nix
+++ b/pkgs/by-name/ea/earthbuild/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "earthbuild";
-  version = "0.8.17";
+  version = "0.8.18";
 
   src = fetchFromGitHub {
     owner = "EarthBuild";
     repo = "earthbuild";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ATdNA9KjAXsxMiez3AF6TxK7OujNDABY8jB6hXeSNpc=";
+    hash = "sha256-ydi649sjAnObI4PrbdwVQifWVHyTmJsj2qqJ54rXllQ=";
   };
 
-  vendorHash = "sha256-49FWzLHEbgwWOXT1uPshdY5risFHInA541Mfhu7v08A=";
+  vendorHash = "sha256-w5JnfSJ5yNtrc6IM2kCWXAJGbszpvA49rQQJ2+ynlg0=";
 
   __structuredAttrs = true;
   subPackages = [
