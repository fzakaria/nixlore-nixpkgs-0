From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] weaviate: 1.39.2 -> 1.41.0
Date: Sat, 28 Nov 2026 02:59:28 +0000
Message-ID: <594440.patch.5c0af832d470@nixpkgs.nixlore.dev>
In-Reply-To: <594440@nixpkgs.nixlore.dev>
References: <594440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594440/commits/5c0af832d47023b3d35391e9ee0943671b45841b
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/we/weaviate/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/weaviate/package.nix b/pkgs/by-name/we/weaviate/package.nix
index eaf17aa12706..a96dbe24559c 100644
--- a/pkgs/by-name/we/weaviate/package.nix
+++ b/pkgs/by-name/we/weaviate/package.nix
@@ -7,16 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "weaviate";
-  version = "1.39.2";
+  version = "1.41.0";
 
   src = fetchFromGitHub {
     owner = "weaviate";
     repo = "weaviate";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3xCCmLQdVPegdJ45MAwkKm98F6IRCCoSJk7jCdwr890=";
+    hash = "sha256-lEInQfp9h5ndWvXJVj4BSmlDRvTf2/Li/bY2JU/nX8E=";
   };
 
-  vendorHash = "sha256-Ndl9EAPsbOmx/LoU6SPLfxvHnR3ziUjDLc5UFvd9Ex0=";
+  vendorHash = "sha256-jfEiEkMu+v+cWxUwqfTpxtqEQB4kzLhrSh1DVny58rY=";
 
   subPackages = [ "cmd/weaviate-server" ];
 
@@ -35,7 +35,9 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "ML-first vector search engine";
     homepage = "https://github.com/weaviate/weaviate";
+    changelog = "https://github.com/weaviate/weaviate/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ kamadorueda ];
+    mainProgram = "weaviate";
   };
 })
