From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] noto-fonts: 2026.11.01 -> 2026.12.01
Date: Tue, 01 Dec 2026 00:50:13 +0000
Message-ID: <595887.patch.c3448d12dd14@nixpkgs.nixlore.dev>
In-Reply-To: <595887@nixpkgs.nixlore.dev>
References: <595887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595887/commits/c3448d12dd1476896c1be48e69bbac3b686d7a1f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noto-fonts/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/noto-fonts/package.nix b/pkgs/by-name/no/noto-fonts/package.nix
index b3b5443167bc..90cd7c533db2 100644
--- a/pkgs/by-name/no/noto-fonts/package.nix
+++ b/pkgs/by-name/no/noto-fonts/package.nix
@@ -23,13 +23,13 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "noto-fonts${suffix}";
-  version = "2026.11.01";
+  version = "2026.12.01";
 
   src = fetchFromGitHub {
     owner = "notofonts";
     repo = "notofonts.github.io";
     tag = "noto-monthly-release-${finalAttrs.version}";
-    hash = "sha256-OO/2s6/N1UM5vtTPsvQgVAWh46rDfkm1iKPSv+ebpE8=";
+    hash = "sha256-0bS6kF41V8Tm/E8DykcQdFX3lGTsB1d1KbfYkD7vRCs=";
   };
 
   nativeBuildInputs = [
