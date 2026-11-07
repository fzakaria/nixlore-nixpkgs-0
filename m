From: "A Frederick Christensen" <fauxmight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webull-desktop: 9.3.0 -> 9.15.1
Date: Sat, 07 Nov 2026 19:15:40 +0000
Message-ID: <584648.patch.7dc6646bcbe4@nixpkgs.nixlore.dev>
In-Reply-To: <584648@nixpkgs.nixlore.dev>
References: <584648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584648/commits/7dc6646bcbe4a86b36ad609e0ec472863632fbf5
X-GitHub-Login: fauxmight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webull-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/webull-desktop/package.nix b/pkgs/by-name/we/webull-desktop/package.nix
index 831a0bd29f02..4e8605ea129e 100644
--- a/pkgs/by-name/we/webull-desktop/package.nix
+++ b/pkgs/by-name/we/webull-desktop/package.nix
@@ -27,11 +27,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "webull-desktop";
-  version = "9.3.0";
+  version = "9.15.0";
 
   src = fetchurl {
-    url = "https://u1sweb.webullfintech.com/us/Webull%20Desktop_9.3.0_9100000072_global_x64signed.deb";
-    hash = "sha256-7xP4Q8eDMj2Pj/Zksr2gROJR1fPd4lz2zPpcAcu2o80=";
+    url = "https://u1sweb.webullfintech.com/us/Webull%20Desktop_9.15.1_9100000100_global_x64signed.deb";
+    hash = "sha256-+lFFIZjWjdCWmPxKkmYZkbH7TeV5oRw76LiB8xst7p4=";
   };
 
   nativeBuildInputs = [
