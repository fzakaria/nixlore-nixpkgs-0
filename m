From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sope: 5.12.11 -> 5.12.12
Date: Tue, 20 Oct 2026 07:56:42 +0000
Message-ID: <576277.patch.d655948205dc@nixpkgs.nixlore.dev>
In-Reply-To: <576277@nixpkgs.nixlore.dev>
References: <576277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576277/commits/d655948205dc895fbeba27744940a48716a256f3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f50448d2756ca779e3fa8851b92e5f611aeb73d7)
---
 pkgs/by-name/so/sope/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/sope/package.nix b/pkgs/by-name/so/sope/package.nix
index dd0b276d1e6e..ec36c66749d9 100644
--- a/pkgs/by-name/so/sope/package.nix
+++ b/pkgs/by-name/so/sope/package.nix
@@ -14,13 +14,13 @@
 
 clangStdenv.mkDerivation rec {
   pname = "sope";
-  version = "5.12.11";
+  version = "5.12.12";
 
   src = fetchFromGitHub {
     owner = "Alinto";
     repo = "sope";
     rev = "SOPE-${version}";
-    hash = "sha256-0G28qDXygDe/TJ2znNE+NVQry3bkqUO59jqtJm/t2S4=";
+    hash = "sha256-DnWUss4nWvgNshL0dQcfUvDriJSEhz6GY/l4nu6xgDM=";
   };
 
   nativeBuildInputs = lib.optional (libpq != null) libpq.pg_config;
