From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jitsi-videobridge: 2.3-318-gbf271b11f -> 2.3-358-gf8efaa72c
Date: Wed, 18 Nov 2026 09:47:47 +0000
Message-ID: <589858.patch.1084b2f5d8d7@nixpkgs.nixlore.dev>
In-Reply-To: <589858@nixpkgs.nixlore.dev>
References: <589858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589858/commits/1084b2f5d8d777150bd34138e2bf9a557df5d359
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jitsi-videobridge/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ji/jitsi-videobridge/package.nix b/pkgs/by-name/ji/jitsi-videobridge/package.nix
index 5eb676850ae4..4a74a2d7b7c0 100644
--- a/pkgs/by-name/ji/jitsi-videobridge/package.nix
+++ b/pkgs/by-name/ji/jitsi-videobridge/package.nix
@@ -11,10 +11,10 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jitsi-videobridge2";
-  version = "2.3-318-gbf271b11f";
+  version = "2.3-358-gf8efaa72c";
   src = fetchurl {
     url = "https://download.jitsi.org/stable/jitsi-videobridge2_${finalAttrs.version}-1_all.deb";
-    hash = "sha256-ZQo4vRsdp1hdafZiwssXcw45VnZuECc6wCC3SiLgJTw=";
+    hash = "sha256-y2noofWCKE+dV5UcwPM24OKrGgtPOWtu2LNXa+pBw4w=";
   };
 
   dontBuild = true;
