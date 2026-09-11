From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nim_builder: add license
Date: Fri, 11 Sep 2026 05:29:07 +0000
Message-ID: <562149.patch.236816ccdf20@nixpkgs.nixlore.dev>
In-Reply-To: <562149@nixpkgs.nixlore.dev>
References: <562149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562149/commits/236816ccdf2077a9a15899ed1612feaff092ffa4
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nim_builder/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ni/nim_builder/package.nix b/pkgs/by-name/ni/nim_builder/package.nix
index 2ee524e1501f..b1485d4f568f 100644
--- a/pkgs/by-name/ni/nim_builder/package.nix
+++ b/pkgs/by-name/ni/nim_builder/package.nix
@@ -19,5 +19,11 @@ stdenv.mkDerivation {
   meta = {
     description = "Internal Nixpkgs utility for buildNimPackage";
     mainProgram = "nim_builder";
+    license =
+      with lib.licenses;
+      AND [
+        mit # For the code from Nixpkgs
+        bsd3 # nim_builder.nim contains some BSD3 code from Nimble
+      ];
   };
 }
