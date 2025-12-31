From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnslookup: 1.11.1 -> 1.11.2
Date: Wed, 31 Dec 2025 17:47:27 +0000
Message-ID: <475682.patch.ed04f62b3778@nixpkgs.nixlore.dev>
In-Reply-To: <475682@nixpkgs.nixlore.dev>
References: <475682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475682/commits/ed04f62b377821d19fbb669df816efc155f07054
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnslookup/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dn/dnslookup/package.nix b/pkgs/by-name/dn/dnslookup/package.nix
index d18d164cffdc..bd82551c29f0 100644
--- a/pkgs/by-name/dn/dnslookup/package.nix
+++ b/pkgs/by-name/dn/dnslookup/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "dnslookup";
-  version = "1.11.1";
+  version = "1.11.2";
 
   src = fetchFromGitHub {
     owner = "ameshkov";
     repo = "dnslookup";
     tag = "v${version}";
-    hash = "sha256-zgEW4ANIlwF0f6YqTQicGhGgLc9RaL7Xy0wg/ICzOK4=";
+    hash = "sha256-jN1JBqCZPoLbdododPRRRGfZugyesWb1Xt+np/xXK6U=";
   };
 
-  vendorHash = "sha256-pdnKYsXBw/IjakUyQym4thnO3gXgvwNm80Ha8AUVt54=";
+  vendorHash = "sha256-FFVxqnFwYsoPt2wCmMpxxe+YkSg6ry71XbFd463uXn4=";
 
   meta = {
     changelog = "https://github.com/ameshkov/dnslookup/releases/tag/v${version}";
