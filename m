From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quake3e: 2025-10-14 -> 2026-10-14
Date: Wed, 14 Oct 2026 08:53:38 +0000
Message-ID: <573945.patch.b627664dde6f@nixpkgs.nixlore.dev>
In-Reply-To: <573945@nixpkgs.nixlore.dev>
References: <573945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573945/commits/b627664dde6f000036e10cf3bf33fca8d076272c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quake3e/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qu/quake3e/package.nix b/pkgs/by-name/qu/quake3e/package.nix
index 4c819e87c73d..e37bac0b11cf 100644
--- a/pkgs/by-name/qu/quake3e/package.nix
+++ b/pkgs/by-name/qu/quake3e/package.nix
@@ -21,13 +21,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "Quake3e";
-  version = "2025-10-14";
+  version = "2026-10-14";
 
   src = fetchFromGitHub {
     owner = "ec-";
     repo = "Quake3e";
     tag = finalAttrs.version;
-    sha256 = "sha256-3Ij0GEPXdl7Lhp9o1Zdwg1tcLgFEay686QjhSlh8iAo=";
+    sha256 = "sha256-jEBjWjg5dJ3ZzxoQxF6YkEtIoWH1k9NFQ8vZ6bYqTMI=";
   };
 
   nativeBuildInputs = [
