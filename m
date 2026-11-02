From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] budgie-desktop: 10.10.3 -> 10.10.4
Date: Mon, 02 Nov 2026 00:11:57 +0000
Message-ID: <582019.patch.62a809a72d0d@nixpkgs.nixlore.dev>
In-Reply-To: <582019@nixpkgs.nixlore.dev>
References: <582019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582019/commits/62a809a72d0d9e0a8a95923dfceeef805c90edda
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/BuddiesOfBudgie/budgie-desktop/compare/v10.10.3...v10.10.4
---
 pkgs/by-name/bu/budgie-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/budgie-desktop/package.nix b/pkgs/by-name/bu/budgie-desktop/package.nix
index c447b9388da0..4296bd46504a 100644
--- a/pkgs/by-name/bu/budgie-desktop/package.nix
+++ b/pkgs/by-name/bu/budgie-desktop/package.nix
@@ -50,14 +50,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "budgie-desktop";
-  version = "10.10.3";
+  version = "10.10.4";
 
   src = fetchFromGitHub {
     owner = "BuddiesOfBudgie";
     repo = "budgie-desktop";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-WEUFB3Q3RQZfsZd/xUn6qmGXPM/dR3sUe6pBnJG3vIk=";
+    hash = "sha256-YMycbv9tllWSZyxPiRTJpelH1LeiO6YVyApKxw4BUhE=";
   };
 
   outputs = [
