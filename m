From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minizign: 0.1.7 -> 0.1.12
Date: Fri, 19 Jun 2026 09:35:59 +0000
Message-ID: <533246.patch.faa78fcaed67@nixpkgs.nixlore.dev>
In-Reply-To: <533246@nixpkgs.nixlore.dev>
References: <533246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533246/commits/faa78fcaed67cbe653fe091f7dac89fbe651af66
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minizign/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/minizign/package.nix b/pkgs/by-name/mi/minizign/package.nix
index 3bab3ac74526..b4769ab4930c 100644
--- a/pkgs/by-name/mi/minizign/package.nix
+++ b/pkgs/by-name/mi/minizign/package.nix
@@ -10,13 +10,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "minizign";
-  version = "0.1.7";
+  version = "0.1.12";
 
   src = fetchFromGitHub {
     owner = "jedisct1";
     repo = "zig-minisign";
     tag = finalAttrs.version;
-    hash = "sha256-W1rfIZqEGaBkLE2Goug4ANBWj6mc4hurVhsJ0NWH4nY=";
+    hash = "sha256-b32qMmXlsgP3UsDefYo0H1YIKa8B2XiNJP3qbfEuxkA=";
   };
 
   nativeBuildInputs = [
