From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] karere: 1.0.3 -> 1.1.0
Date: Mon, 22 Dec 2025 14:59:15 +0000
Message-ID: <473311.patch.92abea034f1f@nixpkgs.nixlore.dev>
In-Reply-To: <473311@nixpkgs.nixlore.dev>
References: <473311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473311/commits/92abea034f1f2e356a33f3021febf1eaf45777aa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1443d4d594c411aae18963f793354f647a1d709a)
---
 pkgs/by-name/ka/karere/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/karere/package.nix b/pkgs/by-name/ka/karere/package.nix
index 22d655cdd542..8fbcf36a4e29 100644
--- a/pkgs/by-name/ka/karere/package.nix
+++ b/pkgs/by-name/ka/karere/package.nix
@@ -19,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "karere";
-  version = "1.0.3";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "tobagin";
     repo = "karere";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-QpKKUP/Lp0nWI+h67Uc2f+4G3LG593hLB7b7IMinThI=";
+    hash = "sha256-4jV2vE7KtdpA9qjKR4xj/w6g1WZD/l8ezRtuFyzJtZ8=";
   };
 
   nativeBuildInputs = [
