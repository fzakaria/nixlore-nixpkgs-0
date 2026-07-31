From: "Tahlon Brahic" <tbrahic@selecttechservices.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tvatprism: add tahlonbrahic as maintainer
Date: Fri, 31 Jul 2026 17:59:17 +0000
Message-ID: <547853.patch.6c1b8e04d4e6@nixpkgs.nixlore.dev>
In-Reply-To: <547853@nixpkgs.nixlore.dev>
References: <547853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547853/commits/6c1b8e04d4e68db30ba01bc9684c0d3f7c643079
X-GitHub-Login: tahlonbrahic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vatprism/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/va/vatprism/package.nix b/pkgs/by-name/va/vatprism/package.nix
index 774f8707aeb8..6a136cb13839 100644
--- a/pkgs/by-name/va/vatprism/package.nix
+++ b/pkgs/by-name/va/vatprism/package.nix
@@ -114,6 +114,9 @@ maven.buildMavenPackage rec {
     mainProgram = "vatprism";
     license = lib.licenses.agpl3Plus;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ thepuzzlemaker ];
+    maintainers = with lib.maintainers; [
+      thepuzzlemaker
+      tahlonbrahic
+    ];
   };
 }
