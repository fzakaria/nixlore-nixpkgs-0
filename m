From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] python3Packages.openai-harmony: 0.0.4 -> 0.0.8
Date: Sun, 09 Nov 2025 07:54:36 +0000
Message-ID: <459995.patch.17b131092da3@nixpkgs.nixlore.dev>
In-Reply-To: <459995@nixpkgs.nixlore.dev>
References: <459995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459995/commits/17b131092da3d09c7b562d3df60896b539970668
X-GitHub-Login: val-mzn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/openai-harmony/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/openai-harmony/default.nix b/pkgs/development/python-modules/openai-harmony/default.nix
index 74251b28ad4e..7de7f6ed6468 100644
--- a/pkgs/development/python-modules/openai-harmony/default.nix
+++ b/pkgs/development/python-modules/openai-harmony/default.nix
@@ -16,19 +16,19 @@
 
 buildPythonPackage rec {
   pname = "openai-harmony";
-  version = "0.0.4";
+  version = "0.0.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openai";
     repo = "harmony";
     rev = "v${version}";
-    hash = "sha256-2LOrMLrNR1D3isbjiv5w+1Ni9IMwMEPPTOnG1rm//ag=";
+    hash = "sha256-CaEldCrjBkjwsVeTzpiAFl/llAnUwJGTlU8Pt8YTV1E=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-tQq6PFMYghIfJu8CddbXFKXxr41GJaElbCCQuSpnaqk=";
+    hash = "sha256-HeUK/S9nUDRTVkLf8CPrHfjBbyGZezZGu5P8XkfStVQ=";
   };
 
   nativeBuildInputs = [
