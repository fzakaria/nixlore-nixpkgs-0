From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcl9Packages.tclreadline: 2.4.1 -> 2.5.0
Date: Thu, 17 Sep 2026 03:28:00 +0000
Message-ID: <564090.patch.0ee3c7b263ad@nixpkgs.nixlore.dev>
In-Reply-To: <564090@nixpkgs.nixlore.dev>
References: <564090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564090/commits/0ee3c7b263ad4a751f794a3789765dd83bfae5c5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tcl-modules/by-name/tc/tclreadline/package.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tcl-modules/by-name/tc/tclreadline/package.nix b/pkgs/development/tcl-modules/by-name/tc/tclreadline/package.nix
index d07982633eb7..38b604101c7e 100644
--- a/pkgs/development/tcl-modules/by-name/tc/tclreadline/package.nix
+++ b/pkgs/development/tcl-modules/by-name/tc/tclreadline/package.nix
@@ -12,13 +12,13 @@
 
 mkTclDerivation (finalAttrs: {
   pname = "tclreadline";
-  version = "2.4.1";
+  version = "2.5.0";
 
   src = fetchFromGitHub {
     owner = "flightaware";
     repo = "tclreadline";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6FIQJsAm28jPIfNG+7xsMlCJSLw9JStOVzDemw2P+EI=";
+    hash = "sha256-7b+d1fBENfTCdyeHSGAnPPAKf2DMiQbxDLXDvhGYQm4=";
   };
 
   nativeBuildInputs = [
