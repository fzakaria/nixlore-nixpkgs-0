From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 87/93] dawncut: remove superflous usage of pname
Date: Tue, 05 May 2026 18:05:13 +0000
Message-ID: <516961.patch.916f1b670b9d@nixpkgs.nixlore.dev>
In-Reply-To: <516961@nixpkgs.nixlore.dev>
References: <516961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516961/commits/916f1b670b9d34d8cb47cf0347669081755594cf
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dawncut/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/da/dawncut/package.nix b/pkgs/by-name/da/dawncut/package.nix
index 60c0032b2b2c..7c13ffd2edaa 100644
--- a/pkgs/by-name/da/dawncut/package.nix
+++ b/pkgs/by-name/da/dawncut/package.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
   version = "1.54a";
 
   src = fetchurl {
-    name = "${pname}-${version}.tar.gz";
+    name = "dawncut-${version}.tar.gz";
     url = "https://geant4.kek.jp/~tanaka/src/dawncut_${
       builtins.replaceStrings [ "." ] [ "_" ] version
     }.taz";
