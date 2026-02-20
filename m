From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.system_stats: 3.2 -> 3.2.1
Date: Fri, 20 Feb 2026 21:23:23 +0000
Message-ID: <492588.patch.11c9c2bd25b9@nixpkgs.nixlore.dev>
In-Reply-To: <492588@nixpkgs.nixlore.dev>
References: <492588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492588/commits/11c9c2bd25b90d005e0d08c425051886f17300d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/system_stats.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/system_stats.nix b/pkgs/servers/sql/postgresql/ext/system_stats.nix
index 15f272007c71..636b87b28e92 100644
--- a/pkgs/servers/sql/postgresql/ext/system_stats.nix
+++ b/pkgs/servers/sql/postgresql/ext/system_stats.nix
@@ -6,13 +6,13 @@
 }:
 postgresqlBuildExtension (finalAttrs: {
   pname = "system_stats";
-  version = "3.2";
+  version = "3.2.1";
 
   src = fetchFromGitHub {
     owner = "EnterpriseDB";
     repo = "system_stats";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/xXnui0S0ZjRw7P8kMAgttHVv8T41aOhM3pM8P0OTig=";
+    hash = "sha256-VuSWpBqd8HeHEqfOcx8gNuCLtVWOkG7FJ8XM8Mp54ls=";
   };
 
   buildFlags = [ "PG_CFLAGS=-Wno-error=vla" ];
