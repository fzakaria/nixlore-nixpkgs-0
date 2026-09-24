From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresql_19: 19beta3 -> 19beta4
Date: Thu, 24 Sep 2026 04:58:13 +0000
Message-ID: <566393.patch.d3b77a9d6cc8@nixpkgs.nixlore.dev>
In-Reply-To: <566393@nixpkgs.nixlore.dev>
References: <566393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566393/commits/d3b77a9d6cc8ea88f23e62d46f674de696c20a24
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/servers/sql/postgresql/19.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/19.nix b/pkgs/servers/sql/postgresql/19.nix
index 1b42f5fc9226..c02973c2f764 100644
--- a/pkgs/servers/sql/postgresql/19.nix
+++ b/pkgs/servers/sql/postgresql/19.nix
@@ -1,7 +1,7 @@
 {
-  version = "19beta3";
-  rev = "refs/tags/REL_19_BETA3";
-  hash = "sha256-Mcf46ksAzOn9hqCiF5kUwNskfFCBxrzqvznnxdwHfnM=";
+  version = "19beta4";
+  rev = "refs/tags/REL_19_BETA4";
+  hash = "sha256-D9Oxe7I9JyAaByRY/z8jYlIlydykJF2YvUZ2ScSD9i4=";
   muslPatches = {
     dont-use-locale-a = {
       url = "https://git.alpinelinux.org/aports/plain/main/postgresql17/dont-use-locale-a-on-musl.patch?id=d69ead2c87230118ae7f72cef7d761e761e1f37e";
