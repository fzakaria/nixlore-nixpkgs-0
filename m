From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_13/20]_h2o:_2.3.0-rolling-2026-10-27_=E2=86=92_2.3.0-rol?= =?utf-8?q?ling-2026-10-29?=
Date: Fri, 06 Nov 2026 08:12:51 +0000
Message-ID: <583911.patch.46b1a2aad5d3@nixpkgs.nixlore.dev>
In-Reply-To: <583911@nixpkgs.nixlore.dev>
References: <583911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583911/commits/46b1a2aad5d3c3eaf2f97f9e2eb28b98cbf0c489
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 11a620533319db0561b6c4581c50f1f69b3dfaff)
---
 pkgs/by-name/h2/h2o/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
index f8193ed2e2eb..748ac119b68b 100644
--- a/pkgs/by-name/h2/h2o/package.nix
+++ b/pkgs/by-name/h2/h2o/package.nix
@@ -29,13 +29,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "h2o";
-  version = "2.3.0-rolling-2026-10-27";
+  version = "2.3.0-rolling-2026-10-29";
 
   src = fetchFromGitHub {
     owner = "h2o";
     repo = "h2o";
-    rev = "229e9c15b2eb709af4e4e43ad5c51400bc05f5c4";
-    hash = "sha256-oQucQcFbNXF56W1Vk8wVT4O/f3cGn8PeVRUhxFhsQ3g=";
+    rev = "3d4e34dd8a66f9d921d12be1c5a8ae4e1532e34a";
+    hash = "sha256-J/cDrQSUjLNGT8Oul0tDB9mynUTHNVPp3CkMxuNq3Lo=";
   };
 
   outputs = [
