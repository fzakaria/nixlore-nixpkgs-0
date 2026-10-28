From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.anonymizer: 3.2.3 -> 3.3.2
Date: Wed, 28 Oct 2026 23:08:06 +0000
Message-ID: <580282.patch.a5a80a8418dc@nixpkgs.nixlore.dev>
In-Reply-To: <580282@nixpkgs.nixlore.dev>
References: <580282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580282/commits/a5a80a8418dc0294c107409b81f4257b1074a333
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/anonymizer.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/anonymizer.nix b/pkgs/servers/sql/postgresql/ext/anonymizer.nix
index 8e867fc1f5e5..f88050ce582f 100644
--- a/pkgs/servers/sql/postgresql/ext/anonymizer.nix
+++ b/pkgs/servers/sql/postgresql/ext/anonymizer.nix
@@ -12,18 +12,18 @@
 
 buildPgrxExtension (finalAttrs: {
   pname = "postgresql_anonymizer";
-  version = "3.2.3";
+  version = "3.3.2";
 
   src = fetchFromGitLab {
     owner = "dalibo";
     repo = "postgresql_anonymizer";
     tag = finalAttrs.version;
-    hash = "sha256-RqDB0gLlQxJBfrMvAXIK62+3+DTWlTFpCaiQTLXt4BM=";
+    hash = "sha256-5HvqQKdE/VhbtQCUJhUo/Ztkuw21xT/0hbd2Y2Ajdc0=";
   };
 
   inherit postgresql;
   cargo-pgrx = cargo-pgrx_0_19_0;
-  cargoHash = "sha256-xQvBdLfxnPw+lvCM+sepfUyGyGK8WI+6kqk4DVY7+s8=";
+  cargoHash = "sha256-pPe9zYWH3ihTyRXz2EKR/c6l0bwdCZZyOqVZz6Sw2qw=";
 
   # Tries to copy extension into postgresql's store path.
   doCheck = false;
