From: "fettgoenner" <paulmatti@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] scipopt-papilo: 2.4.4 -> 3.0.0
Date: Fri, 21 Nov 2025 18:31:01 +0000
Message-ID: <463827.patch.bcabab5a610f@nixpkgs.nixlore.dev>
In-Reply-To: <463827@nixpkgs.nixlore.dev>
References: <463827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463827/commits/bcabab5a610f904eb39e1926304155ecad856044
X-GitHub-Login: pmeinhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scipopt-papilo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scipopt-papilo/package.nix b/pkgs/by-name/sc/scipopt-papilo/package.nix
index 42d7e2948ea1..e5a9dbc3edd2 100644
--- a/pkgs/by-name/sc/scipopt-papilo/package.nix
+++ b/pkgs/by-name/sc/scipopt-papilo/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation rec {
   pname = "scipopt-papilo";
-  version = "2.4.4";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
     owner = "scipopt";
     repo = "papilo";
     tag = "v${version}";
-    hash = "sha256-VHOwr3uIhurab1zI9FeecBXZIp1ee2pk8fhVak6H0+A=";
+    hash = "sha256-oxuXv/xWQiApxrrVdH3aEUOp40Em6kCz/DJXXpCxdzs=";
   };
 
   nativeBuildInputs = [ cmake ];
