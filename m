From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teamspeak6-client: 6.0.0-beta5.1 -> 6.0.0-beta5.2
Date: Tue, 08 Dec 2026 10:55:17 +0000
Message-ID: <599185.patch.1928e41c528f@nixpkgs.nixlore.dev>
In-Reply-To: <599185@nixpkgs.nixlore.dev>
References: <599185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599185/commits/1928e41c528f916750a4c648b9fe79f350e24c07
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit de6d8ccd1cab0be2ebe97365f1779b5559f20ddb)
---
 pkgs/by-name/te/teamspeak6-client/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/teamspeak6-client/package.nix b/pkgs/by-name/te/teamspeak6-client/package.nix
index eb37db05a87a..8334233223e0 100644
--- a/pkgs/by-name/te/teamspeak6-client/package.nix
+++ b/pkgs/by-name/te/teamspeak6-client/package.nix
@@ -36,11 +36,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "teamspeak6-client";
-  version = "6.0.0-beta5.1";
+  version = "6.0.0-beta5.2";
 
   src = fetchurl {
     url = "https://files.teamspeak-services.com/pre_releases/client/${finalAttrs.version}/teamspeak-client.tar.xz";
-    hash = "sha256-92zkjHTj9N+KKrTW0GXXu0G119KuxCLNXdsRO+iwwZM=";
+    hash = "sha256-QsxGxjH8K6poZ2L9yeixWX93RvpKSwR14bgzLIxX3S8=";
   };
 
   sourceRoot = ".";
