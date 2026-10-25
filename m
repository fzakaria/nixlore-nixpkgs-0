From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pingtunnel: 2.10 -> 3.0
Date: Sun, 25 Oct 2026 06:48:30 +0000
Message-ID: <578646.patch.41cda6e78abb@nixpkgs.nixlore.dev>
In-Reply-To: <578646@nixpkgs.nixlore.dev>
References: <578646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578646/commits/41cda6e78abb22ca1092f52f43955bec5eb15c00
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pingtunnel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/pingtunnel/package.nix b/pkgs/by-name/pi/pingtunnel/package.nix
index f2053b3dcbf1..995c2a1f4348 100644
--- a/pkgs/by-name/pi/pingtunnel/package.nix
+++ b/pkgs/by-name/pi/pingtunnel/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "pingtunnel";
-  version = "2.10";
+  version = "3.0";
 
   src = fetchFromGitHub {
     owner = "esrrhs";
     repo = "pingtunnel";
     rev = finalAttrs.version;
-    hash = "sha256-zQf091/BTVvnor8XLHtY1WP1QVcSm0O3k0/+X4bJMSQ=";
+    hash = "sha256-CxRB/RXRA2SkwvnywAgta36TPdUogLS/O93e34IVHK4=";
   };
 
-  vendorHash = "sha256-LXaUNprIC9hEUvY5UtZ9WQxWw419ie6mM3eP/q2REMY=";
+  vendorHash = "sha256-XC55zV7HTro9kJummsuEbMzFwyV/udbgVCQGa3A9ILU=";
 
   ldflags = [
     "-s"
