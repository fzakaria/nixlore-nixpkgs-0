From: "Cobalt" <cobalt@cobalt.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flyctl: 0.5.19 -> 0.5.28
Date: Tue, 08 Dec 2026 11:49:55 +0000
Message-ID: <599207.patch.38c1ab0789f0@nixpkgs.nixlore.dev>
In-Reply-To: <599207@nixpkgs.nixlore.dev>
References: <599207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599207/commits/38c1ab0789f0a36605f5482e702f93d41d6277e1
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/superfly/flyctl/releases/tag/v0.5.28
https://github.com/superfly/flyctl/releases/tag/v0.5.27
https://github.com/superfly/flyctl/releases/tag/v0.5.26
https://github.com/superfly/flyctl/releases/tag/v0.5.25
https://github.com/superfly/flyctl/releases/tag/v0.5.24
https://github.com/superfly/flyctl/releases/tag/v0.5.23
https://github.com/superfly/flyctl/releases/tag/v0.5.22
https://github.com/superfly/flyctl/releases/tag/v0.5.21
https://github.com/superfly/flyctl/releases/tag/v0.5.20
---
 pkgs/by-name/fl/flyctl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flyctl/package.nix b/pkgs/by-name/fl/flyctl/package.nix
index 63d9eaa75516..5e8bb670bd6b 100644
--- a/pkgs/by-name/fl/flyctl/package.nix
+++ b/pkgs/by-name/fl/flyctl/package.nix
@@ -12,7 +12,7 @@
 
 buildGoModule rec {
   pname = "flyctl";
-  version = "0.5.19";
+  version = "0.5.28";
 
   src = fetchFromGitHub {
     owner = "superfly";
@@ -22,11 +22,11 @@ buildGoModule rec {
       cd "$out"
       git rev-parse HEAD > COMMIT
     '';
-    hash = "sha256-BqlLBFRRZXGuhcANITw9VVPQiqO+DK3/7pO+IkZoqHk=";
+    hash = "sha256-etEwAcmg8oJxr3/1aQokQrpd89IZICT4EokDswHdOn8=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-hiOtNJHP7h73FCnIYHCahSRppkjmJvyKBnp8wLgkaVA=";
+  vendorHash = "sha256-3Ttn1M5oAgInkZ2pwJVYmDvTKgfOA1bMv/o1VlaK/N4=";
 
   subPackages = [ "." ];
 
