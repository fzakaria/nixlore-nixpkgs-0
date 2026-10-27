From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] avfs: 1.3.0 -> 1.4.0
Date: Tue, 27 Oct 2026 18:25:33 +0000
Message-ID: <579745.patch.08dd544a1344@nixpkgs.nixlore.dev>
In-Reply-To: <579745@nixpkgs.nixlore.dev>
References: <579745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579745/commits/08dd544a1344f5fb9734726ac1b6f51ab2501ddc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/av/avfs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/av/avfs/package.nix b/pkgs/by-name/av/avfs/package.nix
index 2b8204f131d8..77189711e3e5 100644
--- a/pkgs/by-name/av/avfs/package.nix
+++ b/pkgs/by-name/av/avfs/package.nix
@@ -10,10 +10,10 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "avfs";
-  version = "1.3.0";
+  version = "1.4.0";
   src = fetchurl {
     url = "mirror://sourceforge/avf/${finalAttrs.version}/avfs-${finalAttrs.version}.tar.bz2";
-    sha256 = "sha256-B81p1MDH7QgOgP8EDZgChkBa04pEP9xS3Dle/vEcRLE=";
+    sha256 = "sha256-1Nza9a/XuhRjNLbQA2ADQAEclzB9hCKezgn+aERI+Y4=";
   };
 
   nativeBuildInputs = [ pkg-config ];
