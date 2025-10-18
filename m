From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] re-isearch: 2.20220925.4.0a-unstable-2025-10-10 -> 2.20220925.4.0a-unstable-2025-10-17
Date: Sat, 18 Oct 2025 04:38:43 +0000
Message-ID: <453114.patch.fe7a69a4efbf@nixpkgs.nixlore.dev>
In-Reply-To: <453114@nixpkgs.nixlore.dev>
References: <453114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453114/commits/fe7a69a4efbfb04ebc03e816503f0f0c4dab851b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/re-isearch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/re-isearch/package.nix b/pkgs/by-name/re/re-isearch/package.nix
index 091036fb9fd6..45cad3b370a8 100644
--- a/pkgs/by-name/re/re-isearch/package.nix
+++ b/pkgs/by-name/re/re-isearch/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation {
   pname = "re-Isearch";
-  version = "2.20220925.4.0a-unstable-2025-10-10";
+  version = "2.20220925.4.0a-unstable-2025-10-17";
 
   src = fetchFromGitHub {
     owner = "re-Isearch";
     repo = "re-Isearch";
-    rev = "27dd5bc90a85cb168ebb96be173d0c3a98d714e7";
-    hash = "sha256-aNAAdFeGnZG0EhGLU94mhTFeDAOnWbvXVf9N5KRpbUs=";
+    rev = "4487eae1f59e9e9b4affdb612c217f63cf20b0ca";
+    hash = "sha256-VZ7b/SOWDrDN3eN2ZpH+GxfCJVPABWTIKBUJkE1XFDM=";
   };
 
   patches = [
