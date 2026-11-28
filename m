From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] img4tool: 227 -> 229
Date: Sat, 28 Nov 2026 21:57:03 +0000
Message-ID: <594736.patch.105b11334415@nixpkgs.nixlore.dev>
In-Reply-To: <594736@nixpkgs.nixlore.dev>
References: <594736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594736/commits/105b1133441580da8624d8a1526c3858ef728725
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/img4tool/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/im/img4tool/package.nix b/pkgs/by-name/im/img4tool/package.nix
index 8e76521469bc..87af85a7ffa9 100644
--- a/pkgs/by-name/im/img4tool/package.nix
+++ b/pkgs/by-name/im/img4tool/package.nix
@@ -12,13 +12,13 @@
 }:
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "img4tool";
-  version = "227";
+  version = "229";
 
   src = fetchFromGitHub {
     owner = "tihmstar";
     repo = "img4tool";
     tag = finalAttrs.version;
-    hash = "sha256-sPNPjkAvmShpb9tdaXws9Eq251JBEBOdwgeJMP46Jv4=";
+    hash = "sha256-iF8ZyGG7cZ5mq/nh250NeG7rxBBR7CXnufPgGg6EsGA=";
   };
 
   # Do not depend on git to calculate version, instead
