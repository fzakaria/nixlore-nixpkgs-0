From: =?utf-8?q?Anders_Bj=C3=B8rnkj=C3=A6r_Bennedsgaard?= <abbennedsgaard@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] databricks-cli: 0.290.1 -> 0.290.2
Date: Thu, 23 Apr 2026 07:55:00 +0000
Message-ID: <512666.patch.fe38f9405dda@nixpkgs.nixlore.dev>
In-Reply-To: <512666@nixpkgs.nixlore.dev>
References: <512666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512666/commits/fe38f9405ddaecceaf1047c828b7844768fd6947
X-GitHub-Login: AndersBennedsgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/databricks-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/databricks-cli/package.nix b/pkgs/by-name/da/databricks-cli/package.nix
index 4b670236dbe4..dc930df6dd71 100644
--- a/pkgs/by-name/da/databricks-cli/package.nix
+++ b/pkgs/by-name/da/databricks-cli/package.nix
@@ -10,13 +10,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "databricks-cli";
-  version = "0.290.1";
+  version = "0.290.2";
 
   src = fetchFromGitHub {
     owner = "databricks";
     repo = "cli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-KSwgEju6RRFV0B0dbnutZ/xgnBeSnPW6pyIQwBYg8Ew=";
+    hash = "sha256-kIliLlOd6/1lddWK3VtxoXvP30SajDWB6zVO4gKe9Fo=";
   };
 
   # Otherwise these tests fail asserting that the version is 0.0.0-dev
