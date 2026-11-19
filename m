From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] postgresqlPackages.rum: 1.3.15 -> 1.3.15-unstable-2026-11-18
Date: Thu, 19 Nov 2026 18:50:11 +0000
Message-ID: <590556.patch.4eedede49a9a@nixpkgs.nixlore.dev>
In-Reply-To: <590556@nixpkgs.nixlore.dev>
References: <590556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590556/commits/4eedede49a9ad06f6996d3c1bf6b25d90fc5011c
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Latest master has support for PG19 already.
---
 pkgs/servers/sql/postgresql/ext/rum.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/rum.nix b/pkgs/servers/sql/postgresql/ext/rum.nix
index ef2df4c7f458..5c157c34bd0e 100644
--- a/pkgs/servers/sql/postgresql/ext/rum.nix
+++ b/pkgs/servers/sql/postgresql/ext/rum.nix
@@ -8,13 +8,13 @@
 
 postgresqlBuildExtension (finalAttrs: {
   pname = "rum";
-  version = "1.3.15";
+  version = "1.3.15-unstable-2026-11-18";
 
   src = fetchFromGitHub {
     owner = "postgrespro";
     repo = "rum";
-    tag = finalAttrs.version;
-    hash = "sha256-iOx7u0JURBUUFerRlg3DuidFeBmGFOXz8mu20mQeopo=";
+    rev = "c341a57a188fc2d6a6c44c55fc03fd0f3e43373b";
+    hash = "sha256-8vmhjKn7rIz6Uvo3vFPGZop6gV/2+LxFMyYhuVtER4Q=";
   };
 
   makeFlags = [ "USE_PGXS=1" ];
