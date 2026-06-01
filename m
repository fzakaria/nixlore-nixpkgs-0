From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnslookup: 1.11.2 -> 1.12.0
Date: Mon, 01 Jun 2026 15:46:09 +0000
Message-ID: <526757.patch.14483476019c@nixpkgs.nixlore.dev>
In-Reply-To: <526757@nixpkgs.nixlore.dev>
References: <526757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526757/commits/14483476019c0c0a446a7255d835194a85cf4566
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnslookup/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dn/dnslookup/package.nix b/pkgs/by-name/dn/dnslookup/package.nix
index af7e905e13fe..a0bf7ed7cf11 100644
--- a/pkgs/by-name/dn/dnslookup/package.nix
+++ b/pkgs/by-name/dn/dnslookup/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "dnslookup";
-  version = "1.11.2";
+  version = "1.12.0";
 
   src = fetchFromGitHub {
     owner = "ameshkov";
     repo = "dnslookup";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jN1JBqCZPoLbdododPRRRGfZugyesWb1Xt+np/xXK6U=";
+    hash = "sha256-RxplKQ21mskowAoMpgl4OVRyO7y89XS9CDcFd0RZVIg=";
   };
 
-  vendorHash = "sha256-FFVxqnFwYsoPt2wCmMpxxe+YkSg6ry71XbFd463uXn4=";
+  vendorHash = "sha256-DSicC/NbLOku7kYw1Ketur5qGk3Nh66Kj3NZoP7X524=";
 
   meta = {
     changelog = "https://github.com/ameshkov/dnslookup/releases/tag/v${finalAttrs.version}";
