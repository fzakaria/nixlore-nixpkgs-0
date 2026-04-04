From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] models-dev: 0-unstable-2026-03-26 -> 0-unstable-2026-04-04
Date: Sat, 04 Apr 2026 19:25:39 +0000
Message-ID: <506711.patch.c2fd19f8aab7@nixpkgs.nixlore.dev>
In-Reply-To: <506711@nixpkgs.nixlore.dev>
References: <506711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506711/commits/c2fd19f8aab79ee8e71d5a452e5854097428bcf0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/models-dev/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/models-dev/package.nix b/pkgs/by-name/mo/models-dev/package.nix
index 8d25a5c9bc0d..bf378df29fe7 100644
--- a/pkgs/by-name/mo/models-dev/package.nix
+++ b/pkgs/by-name/mo/models-dev/package.nix
@@ -9,12 +9,12 @@
 }:
 let
   pname = "models-dev";
-  version = "0-unstable-2026-03-26";
+  version = "0-unstable-2026-04-04";
   src = fetchFromGitHub {
     owner = "anomalyco";
     repo = "models.dev";
-    rev = "62015086c67bd76ebeb29cecb468834c9e17b938";
-    hash = "sha256-fIqUY3usE8pf10Q0SmLUZ9VB6TXeyiXcX4j97NRS4u4=";
+    rev = "1eb0b8c8e17ffddd89f53b2a3e426777dc560542";
+    hash = "sha256-KICnZDxBt6eo4sVJCpp2gBJgzht7+qB6i9pykXze7AY=";
   };
 
   node_modules = stdenvNoCC.mkDerivation {
