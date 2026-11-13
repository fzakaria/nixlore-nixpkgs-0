From: "weriomat" <engel@weriomat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] android-ota-payload-extractor: fix typo finallAttrs -> finalAttrs
Date: Fri, 13 Nov 2026 15:58:14 +0000
Message-ID: <587739.patch.51c3c31cd3a8@nixpkgs.nixlore.dev>
In-Reply-To: <587739@nixpkgs.nixlore.dev>
References: <587739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587739/commits/51c3c31cd3a88a8bf4ebf9ade904e99ff1e23148
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/android-ota-payload-extractor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/android-ota-payload-extractor/package.nix b/pkgs/by-name/an/android-ota-payload-extractor/package.nix
index 1c25caa8a744..ea426ceb2598 100644
--- a/pkgs/by-name/an/android-ota-payload-extractor/package.nix
+++ b/pkgs/by-name/an/android-ota-payload-extractor/package.nix
@@ -4,14 +4,14 @@
   fetchFromGitHub,
 }:
 
-buildGoModule (finallAttrs: {
+buildGoModule (finalAttrs: {
   pname = "android-ota-payload-extractor";
   version = "1.1";
 
   src = fetchFromGitHub {
     owner = "tobyxdd";
     repo = "android-ota-payload-extractor";
-    tag = "v${finallAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Ln9HSM3mmba5XrzPCmgdn+erGK1v/POz586K/D4krnY=";
   };
 
