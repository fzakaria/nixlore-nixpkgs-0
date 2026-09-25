From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.anonymizer: 3.2.2 -> 3.2.3
Date: Fri, 25 Sep 2026 13:46:20 +0000
Message-ID: <566854.patch.b7b6b76f2cc2@nixpkgs.nixlore.dev>
In-Reply-To: <566854@nixpkgs.nixlore.dev>
References: <566854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566854/commits/b7b6b76f2cc28643a4d427ead848486c9283d66a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/anonymizer.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/anonymizer.nix b/pkgs/servers/sql/postgresql/ext/anonymizer.nix
index 5b787b577ebe..8e867fc1f5e5 100644
--- a/pkgs/servers/sql/postgresql/ext/anonymizer.nix
+++ b/pkgs/servers/sql/postgresql/ext/anonymizer.nix
@@ -12,13 +12,13 @@
 
 buildPgrxExtension (finalAttrs: {
   pname = "postgresql_anonymizer";
-  version = "3.2.2";
+  version = "3.2.3";
 
   src = fetchFromGitLab {
     owner = "dalibo";
     repo = "postgresql_anonymizer";
     tag = finalAttrs.version;
-    hash = "sha256-no457Cb6SC6ji1iUbRARP9xESgWERjy8OTtGk8hzmrU=";
+    hash = "sha256-RqDB0gLlQxJBfrMvAXIK62+3+DTWlTFpCaiQTLXt4BM=";
   };
 
   inherit postgresql;
