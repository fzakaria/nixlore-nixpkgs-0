From: "Lythe Marvin L. Lacre" <vcs@4rsxyzt.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libunicode: 0.9.3 -> 0.9.4
Date: Sat, 24 Oct 2026 17:24:45 +0000
Message-ID: <578401.patch.fda4aa0ae051@nixpkgs.nixlore.dev>
In-Reply-To: <578401@nixpkgs.nixlore.dev>
References: <578401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578401/commits/fda4aa0ae051a16ef2b9e30844b99cb4d3ad64d0
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/contour-terminal/libunicode/releases/tag/v0.9.4
---
 pkgs/by-name/li/libunicode/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libunicode/package.nix b/pkgs/by-name/li/libunicode/package.nix
index 0d7fd1a8fc91..556e7f333f78 100644
--- a/pkgs/by-name/li/libunicode/package.nix
+++ b/pkgs/by-name/li/libunicode/package.nix
@@ -21,13 +21,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "libunicode";
-  version = "0.9.3";
+  version = "0.9.4";
 
   src = fetchFromGitHub {
     owner = "contour-terminal";
     repo = "libunicode";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-teyo4KYVdS6+WIjOdS5p7fXZJoMQsL7lPugoaAQ07r4=";
+    hash = "sha256-vHJ1o3rP5LjKZzhSFN5RUWAgY69z80H8oWi86h/CjVI=";
   };
 
   nativeBuildInputs = [
