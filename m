From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] warpinator: 2.0.6 -> 2.0.7
Date: Thu, 19 Nov 2026 06:27:27 +0000
Message-ID: <590239.patch.db3bb07a683f@nixpkgs.nixlore.dev>
In-Reply-To: <590239@nixpkgs.nixlore.dev>
References: <590239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590239/commits/db3bb07a683f79aa61fa0da5f9502952a1d3f577
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/warpinator/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wa/warpinator/package.nix b/pkgs/by-name/wa/warpinator/package.nix
index 6dc78579c827..24ca7080b38f 100644
--- a/pkgs/by-name/wa/warpinator/package.nix
+++ b/pkgs/by-name/wa/warpinator/package.nix
@@ -42,13 +42,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "warpinator";
-  version = "2.0.6";
+  version = "2.0.7";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "warpinator";
     rev = finalAttrs.version;
-    hash = "sha256-Z82q+UggN02R4Ix+9fMnJ2qJKCBwvRXToFaCsBbAVf8=";
+    hash = "sha256-IgfP1B0oOkhliZcI70icL/Y2ew4gdGL1pZhNkNkisKI=";
   };
 
   nativeBuildInputs = [
