From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] actiona: 3.11.4 -> 3.11.5
Date: Mon, 02 Nov 2026 22:20:53 +0000
Message-ID: <582435.patch.82fbabd5ec1f@nixpkgs.nixlore.dev>
In-Reply-To: <582435@nixpkgs.nixlore.dev>
References: <582435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582435/commits/82fbabd5ec1f1d04b49af2d03c346b51f361389e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/actiona/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ac/actiona/package.nix b/pkgs/by-name/ac/actiona/package.nix
index 5f32ed6cf058..82a2471c7889 100644
--- a/pkgs/by-name/ac/actiona/package.nix
+++ b/pkgs/by-name/ac/actiona/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "actiona";
-  version = "3.11.4";
+  version = "3.11.5";
 
   src = fetchFromGitHub {
     owner = "Jmgr";
     repo = "actiona";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PQNbbIErw/fnEyIy80+300g3YC4pEqUB/m9l1dXvORU=";
+    hash = "sha256-eCuMaJTQDuQVfZlXsQiFBrY7wqA3R2V2iS61K71D5Uo=";
     fetchSubmodules = true;
   };
 
