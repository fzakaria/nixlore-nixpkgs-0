From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gf: 0-unstable-2026-04-11 -> 0-unstable-2026-05-03
Date: Mon, 04 May 2026 07:04:45 +0000
Message-ID: <516357.patch.43bb2222fc6f@nixpkgs.nixlore.dev>
In-Reply-To: <516357@nixpkgs.nixlore.dev>
References: <516357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516357/commits/43bb2222fc6f2dc697c7995c968c0e13f4fbf054
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gf/gf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gf/gf/package.nix b/pkgs/by-name/gf/gf/package.nix
index e7b92cfdf163..4199b8a864dc 100644
--- a/pkgs/by-name/gf/gf/package.nix
+++ b/pkgs/by-name/gf/gf/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation {
   pname = "gf";
-  version = "0-unstable-2026-04-11";
+  version = "0-unstable-2026-05-03";
 
   src = fetchFromGitHub {
     repo = "gf";
     owner = "nakst";
-    rev = "93066aae8d7328c41f0da9985c680691fafa3fab";
-    hash = "sha256-2nA9c8PAIr8o/of//WUI9XHZgVNtXYsnMaaTOdAMTwc=";
+    rev = "46174e9b25850c9898ca0c2de90af31ad83122d7";
+    hash = "sha256-UnMpV9RCDsJEDBj4/gypzYFhR4IqEVKYKLpvrLlTGaA=";
   };
 
   nativeBuildInputs = [
