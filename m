From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-websearch: 2.1.9 -> 2.2.0
Date: Mon, 28 Sep 2026 18:12:38 +0000
Message-ID: <567971.patch.77e1ef76aa9a@nixpkgs.nixlore.dev>
In-Reply-To: <567971@nixpkgs.nixlore.dev>
References: <567971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567971/commits/77e1ef76aa9a985c8f9395197c20da4acaf0ed45
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open-websearch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/open-websearch/package.nix b/pkgs/by-name/op/open-websearch/package.nix
index a90c445b1761..a7249417cef8 100644
--- a/pkgs/by-name/op/open-websearch/package.nix
+++ b/pkgs/by-name/op/open-websearch/package.nix
@@ -5,7 +5,7 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "open-websearch";
-  version = "2.1.9";
+  version = "2.2.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -14,10 +14,10 @@ buildNpmPackage (finalAttrs: {
     owner = "Aas-ee";
     repo = "open-webSearch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZS56Eoy9IePLeyopv4AK6FU8+b1E8r/WPK6RYDvy6yA=";
+    hash = "sha256-5Hf1e3AgSC0brQqMqAbTt718ly1Ms5GoV0JuDAE1BCc=";
   };
 
-  npmDepsHash = "sha256-Ua20YOYr/D06eMQsgBgfN/W7F74wfjjHXL10XIB0nFA=";
+  npmDepsHash = "sha256-fcRKZroEokDjEY1xiIu5kOqthIK0zx6ZnjpWMkzyIj0=";
 
   meta = {
     description = "Web search MCP server";
