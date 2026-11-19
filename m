From: "Samuel Cobb" <sjcobb2003@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.pgactive: 2.1.9 -> 2.1.10
Date: Thu, 19 Nov 2026 18:43:33 +0000
Message-ID: <590554.patch.c4d6c212c859@nixpkgs.nixlore.dev>
In-Reply-To: <590554@nixpkgs.nixlore.dev>
References: <590554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590554/commits/c4d6c212c8595ab526643385e296cd6814aed10b
X-GitHub-Login: sjcobb2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pgactive.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pgactive.nix b/pkgs/servers/sql/postgresql/ext/pgactive.nix
index b2172b497a4f..8c0f584fc24c 100644
--- a/pkgs/servers/sql/postgresql/ext/pgactive.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgactive.nix
@@ -8,13 +8,13 @@
 }:
 postgresqlBuildExtension (finalAttrs: {
   pname = "pgactive";
-  version = "2.1.9";
+  version = "2.1.10";
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "pgactive";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tiCd0YepVz4ZA62OaTtwLUhWG4pR4K6xg6BuyZK+iWc=";
+    hash = "sha256-gEjB2PaqW9D+M85wUZbhYvKqU9pvwRDEWV6ehEVn+84=";
   };
 
   nativeBuildInputs = [
