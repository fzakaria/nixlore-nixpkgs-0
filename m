From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Revert "sol2: 3.3.1 -> 3.5.0"
Date: Sat, 18 Apr 2026 14:41:51 +0000
Message-ID: <511163.patch.d08ce3494d70@nixpkgs.nixlore.dev>
In-Reply-To: <511163@nixpkgs.nixlore.dev>
References: <511163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511163/commits/d08ce3494d701ab98895dcedf470de6a03aea0ed
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit a873732c1064cf05627faf7a06529e7e96bc12c8.
---
 pkgs/by-name/so/sol2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/sol2/package.nix b/pkgs/by-name/so/sol2/package.nix
index bcee5009a4e8..77e8337fa621 100644
--- a/pkgs/by-name/so/sol2/package.nix
+++ b/pkgs/by-name/so/sol2/package.nix
@@ -10,12 +10,12 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "sol2";
-  version = "3.5.0";
+  version = "3.3.1";
   src = fetchFromGitHub {
     owner = "ThePhD";
     repo = "sol2";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-bW6HD9WLOWizli6LnrkFZKxiT8IdN0QESlok+xCFz1w=";
+    hash = "sha256-7QHZRudxq3hdsfEAYKKJydc4rv6lyN6UIt/2Zmaejx8=";
   };
 
   nativeBuildInputs = [
