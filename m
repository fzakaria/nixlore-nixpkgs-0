From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steel: 0.8.2 -> 0.8.3
Date: Sun, 23 Aug 2026 13:11:03 +0000
Message-ID: <555737.patch.3619a6e93f63@nixpkgs.nixlore.dev>
In-Reply-To: <555737@nixpkgs.nixlore.dev>
References: <555737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555737/commits/3619a6e93f63da557737f59c598e0032b9ee4115
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/steel/package.nix b/pkgs/by-name/st/steel/package.nix
index a4a2417564f2..54e24c073624 100644
--- a/pkgs/by-name/st/steel/package.nix
+++ b/pkgs/by-name/st/steel/package.nix
@@ -19,16 +19,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "steel";
-  version = "0.8.2";
+  version = "0.8.3";
 
   src = fetchFromGitHub {
     owner = "mattwparas";
     repo = "steel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GZ0VeoAwVGnK/Px5IvBGIHlpEsAh2do/QPuYtLexLt4=";
+    hash = "sha256-rfifl52OXqL821l/aJBVbOXO90iPZG0UvjHJxaAIaEI=";
   };
 
-  cargoHash = "sha256-Z5v+8bhIgBCB2pDB5AgX42vFiNkgqjU95gata0sLUrA=";
+  cargoHash = "sha256-2trUpxAQzsJp/ezphLb0A4Z7E/F1Ll1Q2ChrBGyxzEg=";
 
   nativeBuildInputs = [
     curl
