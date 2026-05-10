From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.repmgr: 5.5.0 -> 5.5.1
Date: Sun, 10 May 2026 05:27:39 +0000
Message-ID: <518586.patch.1e9a9aad4eaf@nixpkgs.nixlore.dev>
In-Reply-To: <518586@nixpkgs.nixlore.dev>
References: <518586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518586/commits/1e9a9aad4eaf47de6186bfe9b9bc27e7163b4ae5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/repmgr.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/repmgr.nix b/pkgs/servers/sql/postgresql/ext/repmgr.nix
index c7a08c49d579..4369bd6b958a 100644
--- a/pkgs/servers/sql/postgresql/ext/repmgr.nix
+++ b/pkgs/servers/sql/postgresql/ext/repmgr.nix
@@ -10,13 +10,13 @@
 
 postgresqlBuildExtension (finalAttrs: {
   pname = "repmgr";
-  version = "5.5.0";
+  version = "5.5.1";
 
   src = fetchFromGitHub {
     owner = "EnterpriseDB";
     repo = "repmgr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8G2CzzkWTKEglpUt1Gr7d/DuHJvCIEjsbYDMl3Zt3cs=";
+    hash = "sha256-dyDAJUqEuf57hHUhqJdr2b5BJxjGCbQuH6GtPgtVmE8=";
   };
 
   nativeBuildInputs = [ flex ];
