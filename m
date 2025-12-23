From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc-arm-embedded: 14.3.rel1 -> 15.2.rel1
Date: Tue, 23 Dec 2025 12:49:07 +0000
Message-ID: <473572.patch.f6f16616e3ac@nixpkgs.nixlore.dev>
In-Reply-To: <473572@nixpkgs.nixlore.dev>
References: <473572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473572/commits/f6f16616e3acb69c6f84330e29b9affdea7b4ae1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gc/gcc-arm-embedded-14/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gc/gcc-arm-embedded-14/package.nix b/pkgs/by-name/gc/gcc-arm-embedded-14/package.nix
index b7b1b6650635..fc4595a713a1 100644
--- a/pkgs/by-name/gc/gcc-arm-embedded-14/package.nix
+++ b/pkgs/by-name/gc/gcc-arm-embedded-14/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation rec {
   pname = "gcc-arm-embedded";
-  version = "14.3.rel1";
+  version = "15.2.rel1";
 
   platform =
     {
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
       {
         aarch64-darwin = "30f4d08b219190a37cded6aa796f4549504902c53cfc3c7e044a8490b6eba1f7";
         aarch64-linux = "2d465847eb1d05f876270494f51034de9ace9abe87a4222d079f3360240184d3";
-        x86_64-linux = "8f6903f8ceb084d9227b9ef991490413014d991874a1e34074443c2a72b14dbd";
+        x86_64-linux = "sha256-WXiTKCrIxqsaQHOXfyNimQGEWZZDtMXuNIcKghV4OhY=";
       }
       .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
   };
