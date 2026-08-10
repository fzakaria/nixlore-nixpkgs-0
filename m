From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcli: 2.12.0 -> 2.13.0
Date: Mon, 10 Aug 2026 06:51:01 +0000
Message-ID: <551022.patch.1b780c9db22f@nixpkgs.nixlore.dev>
In-Reply-To: <551022@nixpkgs.nixlore.dev>
References: <551022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551022/commits/1b780c9db22f3ba5bb753503a8c400b0488a2cce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gc/gcli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gc/gcli/package.nix b/pkgs/by-name/gc/gcli/package.nix
index 9f1ea40297f7..e8b20d046b56 100644
--- a/pkgs/by-name/gc/gcli/package.nix
+++ b/pkgs/by-name/gc/gcli/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gcli";
-  version = "2.12.0";
+  version = "2.13.0";
 
   src = fetchFromSourcehut {
     owner = "~herrhotzenplotz";
     repo = "gcli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-k691ocg5rkvGJZDp6X9PRIDaNvVPLcJRoXvwPbyxjLE=";
+    hash = "sha256-Ow899ehIln+2E5j/MNA7XCRSBNCeaJ16ePR/u0qXvos=";
   };
 
   nativeBuildInputs = [
