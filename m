From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xpar: 1.1 -> 2.0
Date: Wed, 02 Sep 2026 18:38:08 +0000
Message-ID: <559236.patch.7b037d633870@nixpkgs.nixlore.dev>
In-Reply-To: <559236@nixpkgs.nixlore.dev>
References: <559236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559236/commits/7b037d6338709c307ea4c4f3f35ad8abc81fce81
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xp/xpar/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xp/xpar/package.nix b/pkgs/by-name/xp/xpar/package.nix
index 9306a857d44c..522cc69820a3 100644
--- a/pkgs/by-name/xp/xpar/package.nix
+++ b/pkgs/by-name/xp/xpar/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xpar";
-  version = "1.1";
+  version = "2.0";
 
   src = fetchFromGitHub {
     owner = "iczelia";
     repo = "xpar";
     rev = finalAttrs.version;
-    hash = "sha256-uY+MAFJdjf6i2LlPqdEkUdTB+9OmV1MaVAIS8GbGKEI=";
+    hash = "sha256-UL3tlLGX6PJYIthXvIWLJB4jfitfkBrnSVoXw6kgP6U=";
   };
 
   nativeBuildInputs = [
