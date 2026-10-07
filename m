From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mactracker: 8.2.1 -> 8.3.1
Date: Wed, 07 Oct 2026 07:12:18 +0000
Message-ID: <571203.patch.38bfb1d54d99@nixpkgs.nixlore.dev>
In-Reply-To: <571203@nixpkgs.nixlore.dev>
References: <571203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571203/commits/38bfb1d54d993297368532be25b3bd5256522a3e
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mactracker/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mactracker/package.nix b/pkgs/by-name/ma/mactracker/package.nix
index f6b9a4a30bad..727587bd6c09 100644
--- a/pkgs/by-name/ma/mactracker/package.nix
+++ b/pkgs/by-name/ma/mactracker/package.nix
@@ -16,11 +16,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "mactracker";
-  version = "8.2.1";
+  version = "8.3.1";
 
   src = fetchurl {
     url = "https://mactracker.ca/downloads/Mactracker_${finalAttrs.version}.zip";
-    hash = "sha256-c78Bj63nJ+/qejUiD7hBEJlxubmIc+wElazwHGRRyfI=";
+    hash = "sha256-Q5mwxYVxMjkIEN/FDigLPODXmOaAuvtMmLma1tQq2i0=";
   };
 
   dontPatch = true;
