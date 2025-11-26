From: "algorithmiker" <104317939+algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tango-database: add changelog to meta
Date: Wed, 26 Nov 2025 20:56:38 +0000
Message-ID: <465368.patch.035cc18bf25e@nixpkgs.nixlore.dev>
In-Reply-To: <465368@nixpkgs.nixlore.dev>
References: <465368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465368/commits/035cc18bf25e53d00b676c27405843fd1cf6528e
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tango-database/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ta/tango-database/package.nix b/pkgs/by-name/ta/tango-database/package.nix
index c363af66d015..e3ea5445403a 100644
--- a/pkgs/by-name/ta/tango-database/package.nix
+++ b/pkgs/by-name/ta/tango-database/package.nix
@@ -60,6 +60,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Tango distributed control system - database server";
     homepage = "https://gitlab.com/tango-controls/TangoDatabase";
+    changelog = "https://gitlab.com/tango-controls/TangoDatabase/-/blob/Database-Release-${version}/RELEASE_NOTES.md";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
     maintainers = [ lib.maintainers.gilice ];
