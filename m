From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icinga2: 2.16.6 -> 2.16.7
Date: Mon, 07 Dec 2026 10:49:50 +0000
Message-ID: <598711.patch.dfe4c84e0731@nixpkgs.nixlore.dev>
In-Reply-To: <598711@nixpkgs.nixlore.dev>
References: <598711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598711/commits/dfe4c84e073168dcc0c655e9ff4559bba414537a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f92180616111d4ce9831fcbaabe9a15e731d24b0)
---
 pkgs/by-name/ic/icinga2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ic/icinga2/package.nix b/pkgs/by-name/ic/icinga2/package.nix
index f29fec8cd009..e6c869f4e950 100644
--- a/pkgs/by-name/ic/icinga2/package.nix
+++ b/pkgs/by-name/ic/icinga2/package.nix
@@ -33,13 +33,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "icinga2${nameSuffix}";
-  version = "2.16.6";
+  version = "2.16.7";
 
   src = fetchFromGitHub {
     owner = "icinga";
     repo = "icinga2";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-GwcYYx1EJReySndIGflGaBuF6SWF/41jIOyv+Fyxgck=";
+    hash = "sha256-YiOeRARLV8hmhjPgOsG2WshUJ/Snh0A9aygtRNWE6+A=";
   };
 
   patches = [
