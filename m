From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ladybird: 0-unstable-2026-02-14 -> 0-unstable-2026-02-21
Date: Sun, 22 Feb 2026 04:39:26 +0000
Message-ID: <492938.patch.606af04108cd@nixpkgs.nixlore.dev>
In-Reply-To: <492938@nixpkgs.nixlore.dev>
References: <492938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492938/commits/606af04108cdc5509124256ba9f99d6b350c2b28
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/ladybird/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
index efc099e1937b..2ca54d860c69 100644
--- a/pkgs/by-name/la/ladybird/package.nix
+++ b/pkgs/by-name/la/ladybird/package.nix
@@ -36,13 +36,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ladybird";
-  version = "0-unstable-2026-02-14";
+  version = "0-unstable-2026-02-21";
 
   src = fetchFromGitHub {
     owner = "LadybirdBrowser";
     repo = "ladybird";
-    rev = "ae9106a29da6b93695da2954e2a43b8ab2c2c112";
-    hash = "sha256-cmF5YVnS2kwS3YghPFcuCAP9PWnDs6xbS8XkdH268Qc=";
+    rev = "3a9a8e38f85bcf7ed5dd8f3e31538ffee087786f";
+    hash = "sha256-j58d/0H6psmrCTSCuBKXRmQ4Lae2OPFUaJ+dQFck1Jo=";
   };
 
   postPatch = ''
