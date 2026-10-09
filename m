From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rapidcheck: 0-unstable-2026-08-06 -> 0-unstable-2026-10-05
Date: Fri, 09 Oct 2026 21:25:43 +0000
Message-ID: <572253.patch.6098d9e6555d@nixpkgs.nixlore.dev>
In-Reply-To: <572253@nixpkgs.nixlore.dev>
References: <572253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572253/commits/6098d9e6555d61df631d5a7b4b7fab206663b4df
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rapidcheck/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/rapidcheck/package.nix b/pkgs/by-name/ra/rapidcheck/package.nix
index 9a7830a18f4e..f2076b35af41 100644
--- a/pkgs/by-name/ra/rapidcheck/package.nix
+++ b/pkgs/by-name/ra/rapidcheck/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rapidcheck";
-  version = "0-unstable-2026-08-06";
+  version = "0-unstable-2026-10-05";
 
   src = fetchFromGitHub {
     owner = "emil-e";
     repo = "rapidcheck";
-    rev = "6e8dadfdafa3a74eabb52ead87f8787f72eccd0b";
-    hash = "sha256-AOHG06EVsOOdvyOohP5hsFuEe7yfXuvkEgFHQUVUs0w=";
+    rev = "2c3c4365aca21ef4e612768fdc95b1ce8b39a651";
+    hash = "sha256-kfiDY6OjXt9C1EOdyHOfnSbaRP/ncNdoN6hKlVTRXJQ=";
   };
 
   outputs = [
