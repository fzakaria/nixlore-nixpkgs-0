From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] river-channel: 0.4.1 -> 0.5.2
Date: Fri, 06 Nov 2026 09:38:19 +0000
Message-ID: <583946.patch.f54dc8b6d1b5@nixpkgs.nixlore.dev>
In-Reply-To: <583946@nixpkgs.nixlore.dev>
References: <583946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583946/commits/f54dc8b6d1b50c055fbc6a33f1cf7f366c918af9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/river-channel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ri/river-channel/package.nix b/pkgs/by-name/ri/river-channel/package.nix
index 5f162c689b8c..1ad3cb6eb6af 100644
--- a/pkgs/by-name/ri/river-channel/package.nix
+++ b/pkgs/by-name/ri/river-channel/package.nix
@@ -14,7 +14,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "river-channel";
-  version = "0.4.1";
+  version = "0.5.2";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Sivecano";
     repo = "channel";
     tag = finalAttrs.version;
-    hash = "sha256-AIP5SO7p2Z8fYeLSoIliSya2fQALV1xkkYfIRdHY6TQ=";
+    hash = "sha256-7okWgYaxybijX9/Ll0JGF12B8YiuQaUT8jNdUTa7tXM=";
   };
 
   nativeBuildInputs = [
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   zigDeps = zig.fetchDeps {
     inherit (finalAttrs) src pname version;
-    hash = "sha256-RD/0GMhzh26P2Hxb/5ksLC4kvLNOG489ojbFwwscIr8=";
+    hash = "sha256-2ZvhTuV8Xakofc4mRiVsrPRXjVFykjZW8KkxZJK6wsA=";
   };
 
   postConfigure = ''
