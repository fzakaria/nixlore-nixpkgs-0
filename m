From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] neverball: add missing licenses
Date: Sat, 04 Oct 2025 14:58:13 +0000
Message-ID: <448555.patch.06d12599ed1f@nixpkgs.nixlore.dev>
In-Reply-To: <448555@nixpkgs.nixlore.dev>
References: <448555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448555/commits/06d12599ed1f6a58bc8ea10a7b6ab2a5aaa9e852
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neverball/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/neverball/package.nix b/pkgs/by-name/ne/neverball/package.nix
index d56ee11a81e7..9526c928c514 100644
--- a/pkgs/by-name/ne/neverball/package.nix
+++ b/pkgs/by-name/ne/neverball/package.nix
@@ -67,7 +67,12 @@ stdenv.mkDerivation rec {
   meta = {
     homepage = "https://neverball.org/";
     description = "Tilt the floor to roll a ball";
-    license = "GPL";
+    license = with lib.licenses; [
+      gpl2Plus
+      ijg
+      mit
+      gpl3Only
+    ];
     maintainers = [ ];
     platforms = with lib.platforms; linux;
   };
