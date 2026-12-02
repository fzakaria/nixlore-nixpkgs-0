From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mactracker: 8.3.1 -> 8.3.3
Date: Wed, 02 Dec 2026 18:03:17 +0000
Message-ID: <596735.patch.4d3f0124c047@nixpkgs.nixlore.dev>
In-Reply-To: <596735@nixpkgs.nixlore.dev>
References: <596735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596735/commits/4d3f0124c047f52e95e4901b1beddb5392ed2f35
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mactracker/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mactracker/package.nix b/pkgs/by-name/ma/mactracker/package.nix
index 727587bd6c09..d7f01ff1b3ab 100644
--- a/pkgs/by-name/ma/mactracker/package.nix
+++ b/pkgs/by-name/ma/mactracker/package.nix
@@ -16,11 +16,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "mactracker";
-  version = "8.3.1";
+  version = "8.3.3";
 
   src = fetchurl {
     url = "https://mactracker.ca/downloads/Mactracker_${finalAttrs.version}.zip";
-    hash = "sha256-Q5mwxYVxMjkIEN/FDigLPODXmOaAuvtMmLma1tQq2i0=";
+    hash = "sha256-wKt18aAWV1tAX+WkmdrcJY9DtGGCT1QQt1aUmwqc2Tw=";
   };
 
   dontPatch = true;
