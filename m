From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xed-editor: 3.9.3 -> 3.9.4
Date: Wed, 09 Dec 2026 14:28:00 +0000
Message-ID: <599858.patch.9dea338d1119@nixpkgs.nixlore.dev>
In-Reply-To: <599858@nixpkgs.nixlore.dev>
References: <599858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599858/commits/9dea338d1119bb710ae5c5492ec1a8a032b8880b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xed-editor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xe/xed-editor/package.nix b/pkgs/by-name/xe/xed-editor/package.nix
index 00c19afd472f..576cf6684a4c 100644
--- a/pkgs/by-name/xe/xed-editor/package.nix
+++ b/pkgs/by-name/xe/xed-editor/package.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xed-editor";
-  version = "3.9.3";
+  version = "3.9.4";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "xed";
     rev = finalAttrs.version;
-    hash = "sha256-ddDiaSiqLWBAt2u0N0OskNw18aeGPELYt/HKnMiKut8=";
+    hash = "sha256-1rWMIrh+Ui/cqGTFhjU7TAhThNlqUY2wmaLxX7Oj4+Y=";
   };
 
   patches = [
