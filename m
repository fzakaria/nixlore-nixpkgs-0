From: "Felix Schausberger" <131732042+FelixSchausberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] man-db: 2.13.1 -> 2.13.3
Date: Thu, 19 Nov 2026 16:42:52 +0000
Message-ID: <590519.patch.c061bd3b278e@nixpkgs.nixlore.dev>
In-Reply-To: <590519@nixpkgs.nixlore.dev>
References: <590519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590519/commits/c061bd3b278e020b0a4aa8acc07fa1e6db221b00
X-GitHub-Login: FelixSchausberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1017)
---
 pkgs/by-name/ma/man-db/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/man-db/package.nix b/pkgs/by-name/ma/man-db/package.nix
index e71caafac480..63b30f3633f7 100644
--- a/pkgs/by-name/ma/man-db/package.nix
+++ b/pkgs/by-name/ma/man-db/package.nix
@@ -29,13 +29,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "man-db";
-  version = "2.13.1";
+  version = "2.13.3";
 
   src = fetchFromGitLab {
     owner = "man-db";
     repo = "man-db";
     tag = finalAttrs.version;
-    hash = "sha256-o85IJCsP5NA4AUhr6SNLOSnAoIEWoEejVG8w08jfyqQ=";
+    hash = "sha256-D1exPmBR/EOxOxrZ3g2FLnvvGJkn9RashixddqWKgfM=";
   };
 
   outputs = [
