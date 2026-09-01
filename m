From: "Rohan" <rohan@coinzoom.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aws-workspaces: add missing dependencies
Date: Tue, 01 Sep 2026 09:27:12 +0000
Message-ID: <558733.patch.e8fbfe0d5094@nixpkgs.nixlore.dev>
In-Reply-To: <558733@nixpkgs.nixlore.dev>
References: <558733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558733/commits/e8fbfe0d50942d3753f662ef4e85bb0f944c49af
X-GitHub-Login: RohanHart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/aws-workspaces/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/aw/aws-workspaces/package.nix b/pkgs/by-name/aw/aws-workspaces/package.nix
index d680759f8c61..2d7d2ee6bce5 100644
--- a/pkgs/by-name/aw/aws-workspaces/package.nix
+++ b/pkgs/by-name/aw/aws-workspaces/package.nix
@@ -16,6 +16,9 @@
   gdk-pixbuf,
   protobufc,
   cyrus_sasl,
+  pcsclite,
+  libfido2,
+  lz4,
 }:
 
 let
@@ -64,6 +67,9 @@ buildFHSEnv {
     protobufc
     cyrus_sasl
     wayland
+    pcsclite
+    libfido2
+    lz4
   ];
 
   extraBwrapArgs = [
