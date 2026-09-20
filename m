From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.pgddl: 0.30 -> 0.31
Date: Sun, 20 Sep 2026 15:13:36 +0000
Message-ID: <565264.patch.0af695b925a2@nixpkgs.nixlore.dev>
In-Reply-To: <565264@nixpkgs.nixlore.dev>
References: <565264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565264/commits/0af695b925a222f3c81c448af6d9031df0665238
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pgddl.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pgddl.nix b/pkgs/servers/sql/postgresql/ext/pgddl.nix
index e76058f1d320..8e4dbae4ee33 100644
--- a/pkgs/servers/sql/postgresql/ext/pgddl.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgddl.nix
@@ -8,13 +8,13 @@
 }:
 postgresqlBuildExtension (finalAttrs: {
   pname = "pgddl";
-  version = "0.30";
+  version = "0.31";
 
   src = fetchFromGitHub {
     owner = "lacanoid";
     repo = "pgddl";
     tag = finalAttrs.version;
-    hash = "sha256-w08IgnobIhlwRGrz+feEnZbI1KrWrMRI4BvNVUZFSSg=";
+    hash = "sha256-8EP3I4DmfzW5B+w/c3V6jvaVWtgZcNjL24sKVlme5hU=";
   };
 
   nativeBuildInputs = [
