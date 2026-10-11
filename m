From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unifi-endpoint: 1.0.4-20 -> 1.1.7-28
Date: Sun, 11 Oct 2026 01:09:11 +0000
Message-ID: <572649.patch.25914a154da5@nixpkgs.nixlore.dev>
In-Reply-To: <572649@nixpkgs.nixlore.dev>
References: <572649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572649/commits/25914a154da5c3a75cbb6ab452f5a47274dcff97
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unifi-endpoint/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/un/unifi-endpoint/package.nix b/pkgs/by-name/un/unifi-endpoint/package.nix
index ea8d09a58865..68b5b3a07d5b 100644
--- a/pkgs/by-name/un/unifi-endpoint/package.nix
+++ b/pkgs/by-name/un/unifi-endpoint/package.nix
@@ -27,14 +27,14 @@
 
 stdenv.mkDerivation {
   pname = "unifi-endpoint";
-  version = "1.0.4-20";
+  version = "1.1.7-28";
 
   strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchurl {
-    url = "https://fw-download.ubnt.com/data/unifi-endpoint-desktop-app-deb/bed2-linux-1.0.4-20-ff164d14-a211-419d-9a04-43192d56a952.deb";
-    hash = "sha256-5UNCzJxRTllGllfgYBSdRvc3G3/bLZ//HrNENIBDEfo=";
+    url = "https://fw-download.ubnt.com/data/unifi-endpoint-desktop-app-deb/55c2-linux-1.1.7-28-54b0e439-ddb5-41be-9e6f-56739775cdd9.deb";
+    hash = "sha256-mWzVcMMNw+yVID7vC8he92g7mZrePlXK3D3b7XWuWa0=";
   };
 
   nativeBuildInputs = [
