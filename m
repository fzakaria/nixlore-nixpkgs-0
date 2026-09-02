From: "Coca" <me@coca.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] npins: 0.5.0 -> 0.5.1
Date: Wed, 02 Sep 2026 16:15:08 +0000
Message-ID: <559198.patch.3b137715c93e@nixpkgs.nixlore.dev>
In-Reply-To: <559198@nixpkgs.nixlore.dev>
References: <559198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559198/commits/3b137715c93eb5b4432fdeb36e69df218375834c
X-GitHub-Login: Coca162
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/np/npins/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/np/npins/package.nix b/pkgs/by-name/np/npins/package.nix
index 3d092fd4fe0b..b6a91692924e 100644
--- a/pkgs/by-name/np/npins/package.nix
+++ b/pkgs/by-name/np/npins/package.nix
@@ -21,16 +21,16 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "npins";
-  version = "0.5.0";
+  version = "0.5.1";
 
   src = fetchFromGitHub {
     owner = "andir";
     repo = "npins";
     tag = finalAttrs.version;
-    sha256 = "sha256-OkPEh0axWs3gUoUyplQexYpEXxyCDYWm5BQpwB2PIqA=";
+    sha256 = "sha256-PRdGQlxpv8qXdQ6KwlP2Ky2HBHDY83lGTSiD6yljUxE=";
   };
 
-  cargoHash = "sha256-ZbdAvt2FRq5fHS0RRndeCrpY3j8Lvn2oTAECteIss5A=";
+  cargoHash = "sha256-N0Hurb/cmXCDS7EZlYCct9WPbUMXvU+0TK1cBY6+mYc=";
 
   cargoBuildFlags = [
     "-p"
