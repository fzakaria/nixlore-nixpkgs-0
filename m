From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fut: 3.3.8 -> 3.3.9
Date: Thu, 29 Oct 2026 13:56:23 +0000
Message-ID: <580514.patch.1aa2b7290ce6@nixpkgs.nixlore.dev>
In-Reply-To: <580514@nixpkgs.nixlore.dev>
References: <580514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580514/commits/1aa2b7290ce66033f7dcc0af877ac7fb2ebd661b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/fut/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fu/fut/package.nix b/pkgs/by-name/fu/fut/package.nix
index 08fcc978b454..b76209ee71df 100644
--- a/pkgs/by-name/fu/fut/package.nix
+++ b/pkgs/by-name/fu/fut/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fut";
-  version = "3.3.8";
+  version = "3.3.9";
 
   src = fetchFromGitHub {
     owner = "fusionlanguage";
     repo = "fut";
     tag = "fut-${finalAttrs.version}";
-    hash = "sha256-PyPEDAFbOrdpnqNS+EMi+KEHRsxSvGK79ebfsS4XM/U=";
+    hash = "sha256-NYTzUluj5EvYQlmQcmdfCdYCkaGSORui3+1aSt0qnSM=";
   };
 
   buildPhase = ''
