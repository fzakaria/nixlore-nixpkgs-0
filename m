From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cambrinary: switch to PEP517 format
Date: Fri, 08 May 2026 14:35:50 +0000
Message-ID: <518087.patch.e81cc2a52796@nixpkgs.nixlore.dev>
In-Reply-To: <518087@nixpkgs.nixlore.dev>
References: <518087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518087/commits/e81cc2a5279602eb3ac4285d1e5c1d9f185274ed
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cambrinary/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/cambrinary/package.nix b/pkgs/by-name/ca/cambrinary/package.nix
index af956766b88c..2688f9f423aa 100644
--- a/pkgs/by-name/ca/cambrinary/package.nix
+++ b/pkgs/by-name/ca/cambrinary/package.nix
@@ -16,11 +16,11 @@ python3Packages.buildPythonApplication {
     hash = "sha256-wDcvpKAY/6lBjO5h3qKH3+Y2G2gm7spcKCXFMt/bAtE=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     python3Packages.flit
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     python3Packages.aiohttp
     python3Packages.beautifulsoup4
   ];
