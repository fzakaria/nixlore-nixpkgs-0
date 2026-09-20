From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] schemamap: fix homepage
Date: Sun, 20 Sep 2026 03:08:25 +0000
Message-ID: <565116.patch.ebb4d0cc5b73@nixpkgs.nixlore.dev>
In-Reply-To: <565116@nixpkgs.nixlore.dev>
References: <565116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565116/commits/ebb4d0cc5b73e3a9a2b62296c6187cd19a0569db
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
