From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginxModules.upstream-check: 0.3.0-unstable-2019-11-03 -> 0.4.0
Date: Mon, 03 Aug 2026 01:11:10 +0000
Message-ID: <548633.patch.986ad070e450@nixpkgs.nixlore.dev>
In-Reply-To: <548633@nixpkgs.nixlore.dev>
References: <548633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548633/commits/986ad070e450a7dd8c5887848f3f5b2e57052b01
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules/upstream-check/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/http/nginx/modules/upstream-check/package.nix b/pkgs/servers/http/nginx/modules/upstream-check/package.nix
index b91fd1190405..780238a06496 100644
--- a/pkgs/servers/http/nginx/modules/upstream-check/package.nix
+++ b/pkgs/servers/http/nginx/modules/upstream-check/package.nix
@@ -6,13 +6,13 @@
 
 mkNginxPlugin (finalAttrs: {
   pname = "upstream-check";
-  version = "0.3.0-unstable-2019-11-03";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "yaoweibin";
     repo = "nginx_upstream_check_module";
-    rev = "e538034b6ad7992080d2403d6d3da56e4f7ac01e";
-    hash = "sha256-lJzVs+B/1VjGiQeDyl0md/6o1AYVgeWxx7+LAwiYxxs=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-UttWL83yG/QbMstfQwv2cK7mJTzR4G5rv7cktPpC6sI=";
   };
 
   meta = {
