From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.pgddl: 0.31 -> 0.32
Date: Mon, 16 Nov 2026 13:20:48 +0000
Message-ID: <589011.patch.96e5918551fb@nixpkgs.nixlore.dev>
In-Reply-To: <589011@nixpkgs.nixlore.dev>
References: <589011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589011/commits/96e5918551fbd1b7eb06ec15fb35a46ef733c16c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pgddl.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pgddl.nix b/pkgs/servers/sql/postgresql/ext/pgddl.nix
index 8e4dbae4ee33..440a723ab6cc 100644
--- a/pkgs/servers/sql/postgresql/ext/pgddl.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgddl.nix
@@ -8,13 +8,13 @@
 }:
 postgresqlBuildExtension (finalAttrs: {
   pname = "pgddl";
-  version = "0.31";
+  version = "0.32";
 
   src = fetchFromGitHub {
     owner = "lacanoid";
     repo = "pgddl";
     tag = finalAttrs.version;
-    hash = "sha256-8EP3I4DmfzW5B+w/c3V6jvaVWtgZcNjL24sKVlme5hU=";
+    hash = "sha256-mrG5tJynF22YwI+948LsHL+FWxsvPeRx29qulmQdvgE=";
   };
 
   nativeBuildInputs = [
