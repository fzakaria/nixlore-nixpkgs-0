From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/19] schemamap: fix homepage
Date: Fri, 25 Sep 2026 22:34:04 +0000
Message-ID: <566993.patch.9f143c4ce1b6@nixpkgs.nixlore.dev>
In-Reply-To: <566993@nixpkgs.nixlore.dev>
References: <566993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566993/commits/9f143c4ce1b6bbbca179c68ed03889204ed900e5
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/schemamap/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/schemamap/package.nix b/pkgs/by-name/sc/schemamap/package.nix
index fb2c5272530d..6fcd7e611dc4 100644
--- a/pkgs/by-name/sc/schemamap/package.nix
+++ b/pkgs/by-name/sc/schemamap/package.nix
@@ -31,7 +31,7 @@ rustPlatform.buildRustPackage rec {
   meta = {
     changelog = "https://github.com/schemamap/schemamap/releases/tag/v${version}";
     description = "Instant batch data import for Postgres";
-    homepage = "https://schemamap.io";
+    homepage = "https://github.com/schemamap/schemamap";
     license = lib.licenses.mit;
     mainProgram = "schemamap";
     maintainers = with lib.maintainers; [ thenonameguy ];
