From: "Jack Rhoa" <dev@jackrhoa.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maccy: 2.7.0 -> 2.7.1
Date: Fri, 02 Oct 2026 04:34:37 +0000
Message-ID: <569286.patch.8b7c89858da0@nixpkgs.nixlore.dev>
In-Reply-To: <569286@nixpkgs.nixlore.dev>
References: <569286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569286/commits/8b7c89858da027cd5d930f964dd81647df51d8e3
X-GitHub-Login: jackrhoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maccy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/maccy/package.nix b/pkgs/by-name/ma/maccy/package.nix
index 11f4fb27270f..7fda6ab74d99 100644
--- a/pkgs/by-name/ma/maccy/package.nix
+++ b/pkgs/by-name/ma/maccy/package.nix
@@ -7,11 +7,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "maccy";
-  version = "2.7.0";
+  version = "2.7.1";
 
   src = fetchurl {
     url = "https://github.com/p0deje/Maccy/releases/download/${finalAttrs.version}/Maccy.app.zip";
-    hash = "sha256-ni/0OTBZpx3NzSfF0RHeMWcwgK4sGP7ES6ZcGrJkODw=";
+    hash = "sha256-84iu403gmgx1MWMTA3hdmTi++akhMOIc4QScj1aq0Hc=";
   };
 
   dontUnpack = true;
