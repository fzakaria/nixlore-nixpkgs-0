From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moonlight: 2026.5.2 -> 2026.7.0
Date: Fri, 10 Jul 2026 16:10:02 +0000
Message-ID: <540422.patch.9f4aad68e775@nixpkgs.nixlore.dev>
In-Reply-To: <540422@nixpkgs.nixlore.dev>
References: <540422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540422/commits/9f4aad68e775015f3f0c747889f9c8bc963517ff
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/moonlight-mod/moonlight/compare/v2026.5.2...v2026.7.0

Changelog: https://raw.githubusercontent.com/moonlight-mod/moonlight/refs/tags/v2026.7.0/CHANGELOG.md
---
 pkgs/by-name/mo/moonlight/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/moonlight/package.nix b/pkgs/by-name/mo/moonlight/package.nix
index d0b746d7243c..9cf4cb77ed4d 100644
--- a/pkgs/by-name/mo/moonlight/package.nix
+++ b/pkgs/by-name/mo/moonlight/package.nix
@@ -17,13 +17,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "moonlight";
-  version = "2026.5.2";
+  version = "2026.7.0";
 
   src = fetchFromGitHub {
     owner = "moonlight-mod";
     repo = "moonlight";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eTya6Y7dw/otqohgYZudkqrcI50740jFUTe4Lyd6GKc=";
+    hash = "sha256-c6F/HGxdpNeKYFwaeyQsa4rtfXnd++Xa3hIdgN2oPwA=";
   };
 
   nativeBuildInputs = [
