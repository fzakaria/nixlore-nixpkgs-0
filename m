From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] omniorb: 4.3.4 -> 4.3.5
Date: Wed, 04 Nov 2026 14:50:26 +0000
Message-ID: <583204.patch.653a8daef85b@nixpkgs.nixlore.dev>
In-Reply-To: <583204@nixpkgs.nixlore.dev>
References: <583204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583204/commits/653a8daef85b709f763b492b3f6ae3e2a4ae90ff
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omniorb/package.nix                   | 4 ++--
 pkgs/development/python-modules/omniorbpy/default.nix | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/om/omniorb/package.nix b/pkgs/by-name/om/omniorb/package.nix
index 966cf0dedbc9..fcb3220bd57c 100644
--- a/pkgs/by-name/om/omniorb/package.nix
+++ b/pkgs/by-name/om/omniorb/package.nix
@@ -9,11 +9,11 @@
 stdenv.mkDerivation (finalAttrs: {
 
   pname = "omniorb";
-  version = "4.3.4";
+  version = "4.3.5";
 
   src = fetchurl {
     url = "mirror://sourceforge/project/omniorb/omniORB/omniORB-${finalAttrs.version}/omniORB-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-eXINQV0jzY2pkoek702gqhvTTT5MexUwcVYArcXtPcM=";
+    hash = "sha256-1XxexDAwsx7rYgtMjkfWK/COq0lF2+qw4JTxDIRHv5M=";
   };
 
   nativeBuildInputs = [ pkg-config ];
diff --git a/pkgs/development/python-modules/omniorbpy/default.nix b/pkgs/development/python-modules/omniorbpy/default.nix
index ae1398e4027e..36ae9688aa4d 100644
--- a/pkgs/development/python-modules/omniorbpy/default.nix
+++ b/pkgs/development/python-modules/omniorbpy/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage (finalAttrs: {
 
   src = fetchurl {
     url = "https://downloads.sourceforge.net/omniorb/omniORBpy-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-pwnDx3ucawhhbhyeEqWpudXMwfLc9vZH8gUBjXf4Gac=";
+    hash = "sha256-etgTjEcbRRMtwbzVsbQptf4H7v6ehXlVjxs2Br3aQXI=";
   };
 
   outputs = [
