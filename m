From: "Konstantin Bogdanov" <konstantin@clickhouse.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] clickhouse: 25.7.5.34-stable -> 25.8.2.29-lts
Date: Mon, 01 Sep 2025 10:56:35 +0000
Message-ID: <439142.patch.92d7b1477e6e@nixpkgs.nixlore.dev>
In-Reply-To: <439142@nixpkgs.nixlore.dev>
References: <439142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439142/commits/92d7b1477e6e6d54bf10fbee313ec69520a39e41
X-GitHub-Login: thevar1able
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clickhouse/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clickhouse/package.nix b/pkgs/by-name/cl/clickhouse/package.nix
index 628ce9cc48a3..1b0a81348266 100644
--- a/pkgs/by-name/cl/clickhouse/package.nix
+++ b/pkgs/by-name/cl/clickhouse/package.nix
@@ -1,10 +1,10 @@
 import ./generic.nix {
-  version = "25.7.5.34-stable";
-  hash = "sha256-0+e2QPsn6EZ28j3HE2TYOpJBN9jSl19Ytbvj+124viw=";
+  version = "25.8.2.29-lts";
+  hash = "sha256-S+1fZuYlZUMkiBlMtufMT5aAi9uwbFMjYW7Dmkt/Now=";
   lts = false;
   nixUpdateExtraArgs = [
     "--version-regex"
-    "^v?(.*-stable)$"
+    "^v?(.*-stable|.*-lts)$"
     "--override-filename"
     "pkgs/by-name/cl/clickhouse/package.nix"
   ];
