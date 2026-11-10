From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simdjson: 5.0.5 -> 5.1.1
Date: Tue, 10 Nov 2026 17:07:54 +0000
Message-ID: <586258.patch.c7f12e8270a4@nixpkgs.nixlore.dev>
In-Reply-To: <586258@nixpkgs.nixlore.dev>
References: <586258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586258/commits/c7f12e8270a4dc9c16fd28acaf6619850a9e2422
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simdjson/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/si/simdjson/package.nix b/pkgs/by-name/si/simdjson/package.nix
index 89594db90e81..569545bdfe3c 100644
--- a/pkgs/by-name/si/simdjson/package.nix
+++ b/pkgs/by-name/si/simdjson/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "simdjson";
-  version = "5.0.5";
+  version = "5.1.1";
 
   src = fetchFromGitHub {
     owner = "simdjson";
     repo = "simdjson";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-smD805QjIwUqTyMC0RmjjRKUX3jJZo/uOHSTvcBzca0=";
+    hash = "sha256-w9vhyjCjm4A094DbiIsWlUx8YajQGXGgNPCYsOOe1Bc=";
   };
 
   outputs = [
