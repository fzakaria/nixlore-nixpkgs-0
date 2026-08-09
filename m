From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hunk: 0.17.7 -> 0.18.0
Date: Sun, 09 Aug 2026 12:08:23 +0000
Message-ID: <550760.patch.a1b95e8adfa6@nixpkgs.nixlore.dev>
In-Reply-To: <550760@nixpkgs.nixlore.dev>
References: <550760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550760/commits/a1b95e8adfa6168d9f66007d17acf8d51943b9fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hunk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hu/hunk/package.nix b/pkgs/by-name/hu/hunk/package.nix
index f6fe97d89fa0..d3a07d79ee59 100644
--- a/pkgs/by-name/hu/hunk/package.nix
+++ b/pkgs/by-name/hu/hunk/package.nix
@@ -10,13 +10,13 @@
 
 let
   pname = "hunk";
-  version = "0.17.7";
+  version = "0.18.0";
 
   src = fetchFromGitHub {
     owner = "modem-dev";
     repo = "hunk";
     tag = "v${version}";
-    hash = "sha256-0i1k5ktVfhmN30gOSAFZrrjzGW61vwTOZ3gw5aS+fd8=";
+    hash = "sha256-IkARkW5haVmc+iZPYe22sUi5Ak+egImdrEugtr2O5A4=";
   };
 
   node_modules = stdenv.mkDerivation {
@@ -56,7 +56,7 @@ let
 
     dontFixup = true;
 
-    outputHash = "sha256-sCxRiPjzvOnNTCMdzl5fd/tTfTHM2TRLFPnX5YjsMXg=";
+    outputHash = "sha256-ueZNCab0yDRgvftao1Wgy8yrcxh1mdnQl6zR237q8WI=";
     outputHashMode = "recursive";
   };
 in
