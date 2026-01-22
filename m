From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdparm: add man output
Date: Thu, 22 Jan 2026 12:40:55 +0000
Message-ID: <482666.patch.4d6f188c9ab8@nixpkgs.nixlore.dev>
In-Reply-To: <482666@nixpkgs.nixlore.dev>
References: <482666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482666/commits/4d6f188c9ab8571c058e4eae10ec82c826e0a288
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdparm/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/sd/sdparm/package.nix b/pkgs/by-name/sd/sdparm/package.nix
index 50b24c0cc4ca..06e4526bf75f 100644
--- a/pkgs/by-name/sd/sdparm/package.nix
+++ b/pkgs/by-name/sd/sdparm/package.nix
@@ -13,6 +13,11 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-xMnvr9vrZi4vlxJwfsSQkyvU0BC7ESmueplSZUburb4=";
   };
 
+  outputs = [
+    "out"
+    "man"
+  ];
+
   meta = {
     homepage = "http://sg.danny.cz/sg/sdparm.html";
     description = "Utility to access SCSI device parameters";
