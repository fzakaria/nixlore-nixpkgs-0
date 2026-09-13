From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pingtunnel: 2.8 -> 2.10
Date: Sun, 13 Sep 2026 19:28:37 +0000
Message-ID: <562991.patch.3b1cebce3cad@nixpkgs.nixlore.dev>
In-Reply-To: <562991@nixpkgs.nixlore.dev>
References: <562991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562991/commits/3b1cebce3cad527ee4bbe55efc7ba6bbc738f7dd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pingtunnel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pingtunnel/package.nix b/pkgs/by-name/pi/pingtunnel/package.nix
index ceb560ed58da..f2053b3dcbf1 100644
--- a/pkgs/by-name/pi/pingtunnel/package.nix
+++ b/pkgs/by-name/pi/pingtunnel/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "pingtunnel";
-  version = "2.8";
+  version = "2.10";
 
   src = fetchFromGitHub {
     owner = "esrrhs";
     repo = "pingtunnel";
     rev = finalAttrs.version;
-    hash = "sha256-qkIeE6gNBUUd5/IhcKhDmXZbzeSTR0r6qCAK/Nz7Kew=";
+    hash = "sha256-zQf091/BTVvnor8XLHtY1WP1QVcSm0O3k0/+X4bJMSQ=";
   };
 
-  vendorHash = "sha256-SkBHFvQn3Q6fl/d1npEspTYhq1YrnusXNWr/Ky4bv64=";
+  vendorHash = "sha256-LXaUNprIC9hEUvY5UtZ9WQxWw419ie6mM3eP/q2REMY=";
 
   ldflags = [
     "-s"
