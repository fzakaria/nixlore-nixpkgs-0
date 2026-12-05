From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ultrastardx: 2026.11.0 -> 2026.12.0
Date: Sat, 05 Dec 2026 00:18:43 +0000
Message-ID: <597730.patch.f24b71f50b30@nixpkgs.nixlore.dev>
In-Reply-To: <597730@nixpkgs.nixlore.dev>
References: <597730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597730/commits/f24b71f50b30cadcb0888fce89caedd3e95a995a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8a1384c0636cb290833e328f36a23e0da0d267b9)
---
 pkgs/by-name/ul/ultrastardx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ul/ultrastardx/package.nix b/pkgs/by-name/ul/ultrastardx/package.nix
index 335c2fbea807..bb9924fc84c9 100644
--- a/pkgs/by-name/ul/ultrastardx/package.nix
+++ b/pkgs/by-name/ul/ultrastardx/package.nix
@@ -46,13 +46,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ultrastardx";
-  version = "2026.11.0";
+  version = "2026.12.0";
 
   src = fetchFromGitHub {
     owner = "UltraStar-Deluxe";
     repo = "USDX";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-1dRLxqkOSoP9bpS9D2pP8S2E1k2BylBYhXfTgsPmlKc=";
+    hash = "sha256-5rRWKigUmqqaxOQ4mU81gk2LiXUIRuwIG+TRCmZ7UDA=";
   };
 
   nativeBuildInputs = [
