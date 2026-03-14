From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] junction: 1.9 -> 1.12
Date: Sat, 14 Mar 2026 19:47:18 +0000
Message-ID: <499900.patch.795598af7cb3@nixpkgs.nixlore.dev>
In-Reply-To: <499900@nixpkgs.nixlore.dev>
References: <499900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499900/commits/795598af7cb3f338d3d635ca0fab8b4eec9596da
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/junction/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ju/junction/package.nix b/pkgs/by-name/ju/junction/package.nix
index e6184d85a8a4..c6e995abf3f9 100644
--- a/pkgs/by-name/ju/junction/package.nix
+++ b/pkgs/by-name/ju/junction/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "junction";
-  version = "1.9";
+  version = "1.12";
 
   src = fetchFromGitHub {
     owner = "sonnyp";
     repo = "junction";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gnFig8C46x73gAUl9VVx3Y3hrhEVeP/DvaYHYuv9RTg=";
+    hash = "sha256-sl/NeElAp/SWHp0BdXycrZYCgm4I4MFx/uHnQf78H8g=";
     fetchSubmodules = true;
   };
 
