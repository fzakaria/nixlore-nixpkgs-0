From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.repmgr: 5.5.1 -> 5.5.2
Date: Tue, 01 Dec 2026 18:12:18 +0000
Message-ID: <596209.patch.f534040d3e2c@nixpkgs.nixlore.dev>
In-Reply-To: <596209@nixpkgs.nixlore.dev>
References: <596209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596209/commits/f534040d3e2c3d2c649031644b7b31c96b8e649c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/repmgr.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/repmgr.nix b/pkgs/servers/sql/postgresql/ext/repmgr.nix
index 43eec836a316..ffb482aabc24 100644
--- a/pkgs/servers/sql/postgresql/ext/repmgr.nix
+++ b/pkgs/servers/sql/postgresql/ext/repmgr.nix
@@ -10,13 +10,13 @@
 
 postgresqlBuildExtension (finalAttrs: {
   pname = "repmgr";
-  version = "5.5.1";
+  version = "5.5.2";
 
   src = fetchFromGitHub {
     owner = "EnterpriseDB";
     repo = "repmgr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dyDAJUqEuf57hHUhqJdr2b5BJxjGCbQuH6GtPgtVmE8=";
+    hash = "sha256-8nByZXVFNQWMregW3fb98dfrroDNTzcu8lm4R0Mlw0I=";
   };
 
   nativeBuildInputs = [ flex ];
