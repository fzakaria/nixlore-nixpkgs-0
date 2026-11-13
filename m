From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adno: 1.0.6 -> 1.0.9
Date: Fri, 13 Nov 2026 04:19:37 +0000
Message-ID: <587505.patch.0a43f87afeea@nixpkgs.nixlore.dev>
In-Reply-To: <587505@nixpkgs.nixlore.dev>
References: <587505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587505/commits/0a43f87afeeadb50c45db3cc46dabf6ed4a6bd36
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adno/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ad/adno/package.nix b/pkgs/by-name/ad/adno/package.nix
index a85a10aeb881..3fabe6cd52d2 100644
--- a/pkgs/by-name/ad/adno/package.nix
+++ b/pkgs/by-name/ad/adno/package.nix
@@ -8,7 +8,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "adno";
-  version = "1.0.6";
+  version = "1.0.9";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -16,10 +16,10 @@ buildNpmPackage (finalAttrs: {
     owner = "adnodev";
     repo = "adno";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FO93b3uQb6eX/BDoFc3ueoqePKEGNi4+SxObeUQ0hjA=";
+    hash = "sha256-RN+Bu7+D5CkcQUAS/Ow3+N4HD+dKUqAezPk2/uPnNGw=";
   };
 
-  npmDepsHash = "sha256-5UOxzIWb2gU+YsvNOWC7SqZVWP2kYa+vzTNPdzBKNko=";
+  npmDepsHash = "sha256-obGUjphHLMxxYqEgR4B4a/OMMTCOTHeTBHTral8dZQk=";
 
   postInstall = ''
     mkdir -p "$out/bin" "$out/share/adno"
