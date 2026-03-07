From: "kjubybot" <kjubybot@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pihole: 6.1.4 -> 6.4
Date: Sat, 07 Mar 2026 22:19:48 +0000
Message-ID: <497718.patch.bc8381ded7d4@nixpkgs.nixlore.dev>
In-Reply-To: <497718@nixpkgs.nixlore.dev>
References: <497718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497718/commits/bc8381ded7d450467915d40c6accefe8e67762e9
X-GitHub-Login: kjubybot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pihole/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pi/pihole/package.nix b/pkgs/by-name/pi/pihole/package.nix
index 93b327eae971..a500df987ef0 100644
--- a/pkgs/by-name/pi/pihole/package.nix
+++ b/pkgs/by-name/pi/pihole/package.nix
@@ -32,7 +32,7 @@
 
 (resholve.mkDerivation rec {
   pname = "pihole";
-  version = "6.1.4";
+  version = "6.4";
 
   src = fetchFromGitHub {
     owner = "pi-hole";
@@ -241,9 +241,7 @@
 
   passthru.tests = nixosTests.pihole-ftl;
 
-  passthru = {
-    inherit stateDir;
-  };
+  passthru = { inherit stateDir; };
 }).overrideAttrs
   (old: {
     # Resholve can't fix the hardcoded absolute paths, so substitute them before resholving
