From: "Duane McKinney" <dmckinney@dabmi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] fix dependencies
Date: Sun, 03 May 2026 12:08:20 +0000
Message-ID: <516089.patch.6497e1c1cae0@nixpkgs.nixlore.dev>
In-Reply-To: <516089@nixpkgs.nixlore.dev>
References: <516089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516089/commits/6497e1c1cae09455addb9a6bd97e574e670726f4
X-GitHub-Login: DewJunkie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/remote/citrix-workspace/generic.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
index 2321f370f986..6ad033c2da01 100644
--- a/pkgs/applications/networking/remote/citrix-workspace/generic.nix
+++ b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
@@ -78,6 +78,13 @@
   xdpyinfo,
   libxcb,
   zlib,
+  webkitgtk_4_0,
+  webkitgtk_4_1,
+  networkmanager,
+  libproxy,
+  gpgme,
+  libayatana-appindicator,
+  pugixml,
 
   homepage,
   version,
@@ -214,6 +221,13 @@ stdenv.mkDerivation rec {
     libxmu
     libxtst
     zlib
+    webkitgtk_4_0
+    webkitgtk_4_1
+    networkmanager
+    libproxy
+    gpgme
+    libayatana-appindicator
+    pugixml
   ];
 
   runtimeDependencies = [
