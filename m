From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jitsi-meet-prosody: 1.0.9442 -> 1.0.9644
Date: Thu, 19 Nov 2026 15:20:08 +0000
Message-ID: <590494.patch.dc5e613d11d3@nixpkgs.nixlore.dev>
In-Reply-To: <590494@nixpkgs.nixlore.dev>
References: <590494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590494/commits/dc5e613d11d332b2f2df44a696ea8d96a9deeca8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jitsi-meet-prosody/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ji/jitsi-meet-prosody/package.nix b/pkgs/by-name/ji/jitsi-meet-prosody/package.nix
index 76249e33adb0..95499ad693ab 100644
--- a/pkgs/by-name/ji/jitsi-meet-prosody/package.nix
+++ b/pkgs/by-name/ji/jitsi-meet-prosody/package.nix
@@ -8,10 +8,10 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jitsi-meet-prosody";
-  version = "1.0.9442";
+  version = "1.0.9644";
   src = fetchurl {
     url = "https://download.jitsi.org/stable/jitsi-meet-prosody_${finalAttrs.version}-1_all.deb";
-    hash = "sha256-GAIUYuyI10dfxAU9rShxu6WD3n2FXWSnVb/huNA4ZzE=";
+    hash = "sha256-cwbLlt4Gea62yj1+7MopSaeamL7hMElTbJRxawfUwiE=";
   };
 
   nativeBuildInputs = [ dpkg ];
