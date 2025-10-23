From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scipopt-papilo: 2.4.3 -> 2.4.4
Date: Thu, 23 Oct 2025 15:48:04 +0000
Message-ID: <454948.patch.08afa1299a86@nixpkgs.nixlore.dev>
In-Reply-To: <454948@nixpkgs.nixlore.dev>
References: <454948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454948/commits/08afa1299a8683db847b96647a567e43098195c6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scipopt-papilo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scipopt-papilo/package.nix b/pkgs/by-name/sc/scipopt-papilo/package.nix
index ef557c5904e8..f5382f468ee9 100644
--- a/pkgs/by-name/sc/scipopt-papilo/package.nix
+++ b/pkgs/by-name/sc/scipopt-papilo/package.nix
@@ -12,7 +12,7 @@
 
 stdenv.mkDerivation rec {
   pname = "scipopt-papilo";
-  version = "2.4.3";
+  version = "2.4.4";
 
   # To correlate scipVersion and version, check: https://scipopt.org/#news
   scipVersion = "9.2.3";
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
     owner = "scipopt";
     repo = "papilo";
     tag = "v${version}";
-    hash = "sha256-SsRAwidqvisoDODBLRatVWFw7wGeLUavmPXSlPmD7d8=";
+    hash = "sha256-VHOwr3uIhurab1zI9FeecBXZIp1ee2pk8fhVak6H0+A=";
   };
 
   nativeBuildInputs = [ cmake ];
