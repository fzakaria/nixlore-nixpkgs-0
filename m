From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] memorado: 0.6 -> 0.7
Date: Sat, 04 Apr 2026 19:35:52 +0000
Message-ID: <506721.patch.b8279a4030de@nixpkgs.nixlore.dev>
In-Reply-To: <506721@nixpkgs.nixlore.dev>
References: <506721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506721/commits/b8279a4030de8b92d6a03a347044b8229077d766
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/memorado/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/memorado/package.nix b/pkgs/by-name/me/memorado/package.nix
index a1fd942c7c7a..79f10c8ca66b 100644
--- a/pkgs/by-name/me/memorado/package.nix
+++ b/pkgs/by-name/me/memorado/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "memorado";
-  version = "0.6";
+  version = "0.7";
 
   src = fetchFromGitHub {
     owner = "wbernard";
     repo = "Memorado";
     tag = finalAttrs.version;
-    hash = "sha256-pHbZ8zBfgAHLmCaMRS4MS/awFat41OG++hSSHz3k2KM=";
+    hash = "sha256-/AGrtVULG8rnfdd3dYqftv2YU+SjhdCQMQSlc8oY8zI=";
   };
 
   nativeBuildInputs = [
