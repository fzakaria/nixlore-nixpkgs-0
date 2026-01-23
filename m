From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] florist: use pname instead of name
Date: Fri, 23 Jan 2026 10:21:34 +0000
Message-ID: <483013.patch.af1c85710a1f@nixpkgs.nixlore.dev>
In-Reply-To: <483013@nixpkgs.nixlore.dev>
References: <483013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483013/commits/af1c85710a1fee84531cf79b17692890d83a22f6
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/florist/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/florist/package.nix b/pkgs/by-name/fl/florist/package.nix
index e211498e7ce8..0b42024181bb 100644
--- a/pkgs/by-name/fl/florist/package.nix
+++ b/pkgs/by-name/fl/florist/package.nix
@@ -7,7 +7,7 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  name = "florist";
+  pname = "florist";
   version = "24.2";
 
   src = fetchFromGitHub {
