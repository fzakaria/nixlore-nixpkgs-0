From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modd: unstable-2021-12-15 -> 0.8-unstable-2025-05-23
Date: Sat, 26 Sep 2026 23:24:43 +0000
Message-ID: <567275.patch.adec105cb49a@nixpkgs.nixlore.dev>
In-Reply-To: <567275@nixpkgs.nixlore.dev>
References: <567275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567275/commits/adec105cb49a4ec6defe40de5bd6bc66ce694caa
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/modd/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mo/modd/package.nix b/pkgs/by-name/mo/modd/package.nix
index 5d9d37258f54..536b414f6c50 100644
--- a/pkgs/by-name/mo/modd/package.nix
+++ b/pkgs/by-name/mo/modd/package.nix
@@ -6,22 +6,27 @@
 
 buildGoModule {
   pname = "modd";
-  version = "unstable-2021-12-15";
+  version = "0.8-unstable-2025-05-23";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "cortesi";
     repo = "modd";
-    rev = "6083f9d1c171bd3292945672dab654a70d205945";
-    sha256 = "sha256-KDZyOnytDLyybHTgU1v/NpiomeHXMIUHiQ+Xpmwyo0w=";
+    rev = "b0059d0906426927e0938dc9a01ada2163d98ba3";
+    hash = "sha256-g7wV5+VrycAA0JTJ5VkfW95oTp8Bg8e0x1q8Wmt3TTU=";
   };
 
-  vendorHash = "sha256-O+hJRMSwV/9NHxbaLjloCWnfPugfRYaXNve098wjbqQ=";
+  vendorHash = "sha256-AY8h+3uGqrHdf1Vahkzd/Fv5WTZAmTYAj/oBXX8YOBg=";
 
   ldflags = [
     "-s"
     "-w"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "Flexible developer tool that runs processes and responds to filesystem changes";
     mainProgram = "modd";
