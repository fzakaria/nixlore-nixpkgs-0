From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zigscient: 0.17.0 -> 0.17.1
Date: Fri, 16 Oct 2026 07:36:46 +0000
Message-ID: <574745.patch.32acc9340853@nixpkgs.nixlore.dev>
In-Reply-To: <574745@nixpkgs.nixlore.dev>
References: <574745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574745/commits/32acc93408538b4ae076ebe875cfbd61e3bda51e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zi/zigscient/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zi/zigscient/package.nix b/pkgs/by-name/zi/zigscient/package.nix
index b4b1d856a8d3..e079bfd4cd65 100644
--- a/pkgs/by-name/zi/zigscient/package.nix
+++ b/pkgs/by-name/zi/zigscient/package.nix
@@ -7,7 +7,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "zigscient";
-  version = "0.17.0";
+  version = "0.17.1";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "llogick";
     repo = "zigscient";
     tag = finalAttrs.version;
-    hash = "sha256-tWgUZm9kW8B/tCIx5g2N4mVRiqKxLy+YuxBv0iSvLds=";
+    hash = "sha256-YlR4X0Y9xF6MgRMYpMlvVwb6u2MqDaIjVWnG6Ko+e4I=";
   };
 
   meta = {
