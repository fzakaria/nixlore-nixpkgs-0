From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glaze: 8.2.0 -> 8.3.0
Date: Sun, 06 Sep 2026 15:52:14 +0000
Message-ID: <560584.patch.763e099834cf@nixpkgs.nixlore.dev>
In-Reply-To: <560584@nixpkgs.nixlore.dev>
References: <560584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560584/commits/763e099834cf0258ba006f94ea981697423255ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glaze/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gl/glaze/package.nix b/pkgs/by-name/gl/glaze/package.nix
index 37e3a3077443..b6c4664a9508 100644
--- a/pkgs/by-name/gl/glaze/package.nix
+++ b/pkgs/by-name/gl/glaze/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "glaze";
-  version = "8.2.0";
+  version = "8.3.0";
 
   src = fetchFromGitHub {
     owner = "stephenberry";
     repo = "glaze";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-OjBv5DGAmrxAp5s6WdccRd1aB/K53TtoMmPAWggOx0k=";
+    hash = "sha256-fP68d+m8xsZpH9Alku/MGBKHu9gKNGowsW7mw3nMzgU=";
   };
 
   nativeBuildInputs = [ cmake ];
