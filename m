From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcl8Packages.tclreadline: 2.4.1 -> 2.5.0
Date: Thu, 17 Sep 2026 03:27:56 +0000
Message-ID: <564089.patch.50a0e86db969@nixpkgs.nixlore.dev>
In-Reply-To: <564089@nixpkgs.nixlore.dev>
References: <564089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564089/commits/50a0e86db969d3dd94a0bf011368156386387275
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
