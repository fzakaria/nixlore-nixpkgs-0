From: "pmeinhold" <paulmatti@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] scipopt-gcg: 4.0.0 -> 4.0.1
Date: Tue, 10 Feb 2026 13:58:42 +0000
Message-ID: <489095.patch.3b6dcbec6c1d@nixpkgs.nixlore.dev>
In-Reply-To: <489095@nixpkgs.nixlore.dev>
References: <489095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489095/commits/3b6dcbec6c1daac9600d2df00119a2403a025fb8
X-GitHub-Login: pmeinhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scipopt-gcg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scipopt-gcg/package.nix b/pkgs/by-name/sc/scipopt-gcg/package.nix
index f6187a5a5497..e314a8816fc9 100644
--- a/pkgs/by-name/sc/scipopt-gcg/package.nix
+++ b/pkgs/by-name/sc/scipopt-gcg/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation rec {
   pname = "scipopt-gcg";
-  version = "4.0.0";
+  version = "4.0.1";
 
   src = fetchFromGitHub {
     owner = "scipopt";
     repo = "gcg";
     tag = "v${version}";
-    hash = "sha256-HMhb35Zkjt3yzYk6X1OfigZjJrLuelrkQyCBs/UpFjc=";
+    hash = "sha256-eu7JHtG10/4rzr4xSdoFJjGQ+X5OeWelkEWJOO7QQmE=";
   };
 
   nativeBuildInputs = [
