From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jitsi-videobridge: 2.3-307-g4bb0aead1 -> 2.3-318-gbf271b11f
Date: Tue, 22 Sep 2026 08:19:35 +0000
Message-ID: <565773.patch.455a83559637@nixpkgs.nixlore.dev>
In-Reply-To: <565773@nixpkgs.nixlore.dev>
References: <565773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565773/commits/455a83559637160caaf4fb907578acfc8fdfc2a7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jitsi-videobridge/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ji/jitsi-videobridge/package.nix b/pkgs/by-name/ji/jitsi-videobridge/package.nix
index ea0ca903b091..5eb676850ae4 100644
--- a/pkgs/by-name/ji/jitsi-videobridge/package.nix
+++ b/pkgs/by-name/ji/jitsi-videobridge/package.nix
@@ -11,10 +11,10 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jitsi-videobridge2";
-  version = "2.3-307-g4bb0aead1";
+  version = "2.3-318-gbf271b11f";
   src = fetchurl {
     url = "https://download.jitsi.org/stable/jitsi-videobridge2_${finalAttrs.version}-1_all.deb";
-    hash = "sha256-5im9MH8xwJMH3PklZX/Tli641HmmxV6df5jWfsBYxDo=";
+    hash = "sha256-ZQo4vRsdp1hdafZiwssXcw45VnZuECc6wCC3SiLgJTw=";
   };
 
   dontBuild = true;
