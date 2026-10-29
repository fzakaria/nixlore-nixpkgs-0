From: "Sapphire" <imsapphire0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] vrcx: bump electron to 44
Date: Thu, 29 Oct 2026 01:02:09 +0000
Message-ID: <580329.patch.70ab55d7ccab@nixpkgs.nixlore.dev>
In-Reply-To: <580329@nixpkgs.nixlore.dev>
References: <580329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580329/commits/70ab55d7ccab9db74d7b10c2fd1eff5fee11437a
X-GitHub-Login: OscarLezcano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4a41eccb2de4c10b8f3f2eaeae08b2f620200190)
---
 pkgs/by-name/vr/vrcx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vr/vrcx/package.nix b/pkgs/by-name/vr/vrcx/package.nix
index 639f063473c8..85b46167d30f 100644
--- a/pkgs/by-name/vr/vrcx/package.nix
+++ b/pkgs/by-name/vr/vrcx/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   nodejs_24,
-  electron_42,
+  electron_44,
   makeWrapper,
   fetchFromGitHub,
   buildNpmPackage,
@@ -13,7 +13,7 @@
 }:
 let
   node = nodejs_24;
-  electron = electron_42;
+  electron = electron_44;
   dotnet = dotnetCorePackages.dotnet_10;
 in
 buildNpmPackage (finalAttrs: {
