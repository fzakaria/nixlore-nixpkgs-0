From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/3]_dislocker:_0.7.3-unstable-2026-08-31_=E2=86=92_0.7.?= =?utf-8?q?4?=
Date: Tue, 27 Oct 2026 02:26:02 +0000
Message-ID: <579490.patch.1962e8dc39c2@nixpkgs.nixlore.dev>
In-Reply-To: <579490@nixpkgs.nixlore.dev>
References: <579490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579490/commits/1962e8dc39c2f0f25367985ff220ff0586d87e73
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Aorimn/dislocker/blob/master/CHANGELOG.md#v074
Diff: https://github.com/Aorimn/dislocker/compare/0706462db88efe8df88150e4c3e4332b808f4581...v0.7.4
(cherry picked from commit 3143826d3bdac82c61d0a35b653959029cbf0d00)
---
 pkgs/by-name/di/dislocker/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/dislocker/package.nix b/pkgs/by-name/di/dislocker/package.nix
index 0b87d8d60c72..f0e43fef4983 100644
--- a/pkgs/by-name/di/dislocker/package.nix
+++ b/pkgs/by-name/di/dislocker/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dislocker";
-  version = "0.7.3-unstable-2026-08-31";
+  version = "0.7.4";
 
   src = fetchFromGitHub {
     owner = "Aorimn";
     repo = "dislocker";
-    rev = "0706462db88efe8df88150e4c3e4332b808f4581";
-    hash = "sha256-lH2BdMcseZDw5gtzY5V0Gyy4MS0I8Vlyb0uZkkZdcbM=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+T+B8pJDvL8sa2zCVl43RMw7M3i2mRD8+vFbEILL0Io=";
   };
 
   nativeBuildInputs = [
