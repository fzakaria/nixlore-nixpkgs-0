From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] floorp-unwrapped: 11.29.0 -> 12.0.16
Date: Sat, 16 Aug 2025 08:42:54 +0000
Message-ID: <434179.patch.675b76b7c5ac@nixpkgs.nixlore.dev>
In-Reply-To: <434179@nixpkgs.nixlore.dev>
References: <434179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434179/commits/675b76b7c5ac441054733e380fd71b23309d37ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/floorp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/floorp/default.nix b/pkgs/applications/networking/browsers/floorp/default.nix
index 141699f7f7dd..f1ebc64ec14f 100644
--- a/pkgs/applications/networking/browsers/floorp/default.nix
+++ b/pkgs/applications/networking/browsers/floorp/default.nix
@@ -9,7 +9,7 @@
 (
   (buildMozillaMach rec {
     pname = "floorp";
-    packageVersion = "11.29.0";
+    packageVersion = "12.0.16";
     applicationName = "Floorp";
     binaryName = "floorp";
     branding = "browser/branding/official";
