From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uhttpd: 0-unstable-2026-10-19 -> 0-unstable-2026-11-05
Date: Thu, 12 Nov 2026 02:53:33 +0000
Message-ID: <586996.patch.a6d9121fbc7b@nixpkgs.nixlore.dev>
In-Reply-To: <586996@nixpkgs.nixlore.dev>
References: <586996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586996/commits/a6d9121fbc7b21a5cd22b168584cfcc23983e7d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uh/uhttpd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/uh/uhttpd/package.nix b/pkgs/by-name/uh/uhttpd/package.nix
index 7ba2008f6b2b..6e91220d77ee 100644
--- a/pkgs/by-name/uh/uhttpd/package.nix
+++ b/pkgs/by-name/uh/uhttpd/package.nix
@@ -15,12 +15,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "uhttpd";
-  version = "0-unstable-2026-10-19";
+  version = "0-unstable-2026-11-05";
 
   src = fetchgit {
     url = "https://git.openwrt.org/project/uhttpd.git";
-    rev = "ca796d7dec5697a2d1a7a42be79677f239b64282";
-    hash = "sha256-jt1VLq+561y1k8uyChUwT2/TA/1iZYK8GgPi+i+5dUU=";
+    rev = "93b05e0b65d91c23c5aa8fdde378df1f174ec71d";
+    hash = "sha256-G6Li7itLvnETayPAm0u+EOE3/74QfZViVd3sVbUwvbA=";
   };
 
   nativeBuildInputs = [
