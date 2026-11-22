From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rush-lyrics: 7.5.1 -> 7.5.2
Date: Sun, 22 Nov 2026 06:43:40 +0000
Message-ID: <591610.patch.17711b43ed4e@nixpkgs.nixlore.dev>
In-Reply-To: <591610@nixpkgs.nixlore.dev>
References: <591610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591610/commits/17711b43ed4e89fdd35acb69c0086444f72fecd7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rush-lyrics/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ru/rush-lyrics/package.nix b/pkgs/by-name/ru/rush-lyrics/package.nix
index 22cb7cded4de..d2aa5d93542c 100644
--- a/pkgs/by-name/ru/rush-lyrics/package.nix
+++ b/pkgs/by-name/ru/rush-lyrics/package.nix
@@ -35,13 +35,13 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   pname = "rush-lyrics";
-  version = "7.5.1";
+  version = "7.5.2";
 
   src = fetchFromGitHub {
     owner = "shub39";
     repo = "Rush";
     tag = finalAttrs.version;
-    hash = "sha256-nstiiamUqvH7usKo5JCLPDfWGEqUvXnPelqN9NxBFAs=";
+    hash = "sha256-7JGM+EOe2keYvS0hdgN7Ye7aVuroG+/72veH7GpxrWg=";
   };
 
   patches = [
