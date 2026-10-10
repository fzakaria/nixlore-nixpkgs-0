From: "kaynetik" <aleksandar@nesovic.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hunk: 0.22.0 -> 0.23.0
Date: Sat, 10 Oct 2026 12:36:36 +0000
Message-ID: <572473.patch.2696d207610e@nixpkgs.nixlore.dev>
In-Reply-To: <572473@nixpkgs.nixlore.dev>
References: <572473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572473/commits/2696d207610e07e83217979d48bea24897123cc5
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: kaynetik <aleksandar@nesovic.dev>
---
 pkgs/by-name/hu/hunk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hu/hunk/package.nix b/pkgs/by-name/hu/hunk/package.nix
index 37b679ceed69..85fb957f6d07 100644
--- a/pkgs/by-name/hu/hunk/package.nix
+++ b/pkgs/by-name/hu/hunk/package.nix
@@ -12,13 +12,13 @@
 
 let
   pname = "hunk";
-  version = "0.22.0";
+  version = "0.23.0";
 
   src = fetchFromGitHub {
     owner = "modem-dev";
     repo = "hunk";
     tag = "v${version}";
-    hash = "sha256-dc4/xLAyQe7mL/KMcpjsjgHzgf0tRomQAemVABwUWFY=";
+    hash = "sha256-JQRNs0JG3v7lN1rFNikMyevAQjV0vfCCXjfPxmcKmqQ=";
   };
 
   node_modules = stdenv.mkDerivation {
@@ -58,7 +58,7 @@ let
 
     dontFixup = true;
 
-    outputHash = "sha256-hWfG2T3Tfa69nX50OFW5XNRQxMc5lideDEUPw6G26qA=";
+    outputHash = "sha256-svON/Z2rtRHLQlbks65si2U/vjrwOw2G4QziXTGVWjo=";
     outputHashMode = "recursive";
   };
 in
