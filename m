From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] php83: 8.3.35 -> 8.3.36, fixes CVE-2026-109618, CVE-2026-109619
Date: Wed, 21 Oct 2026 14:29:00 +0000
Message-ID: <576865.patch.f8a7b9a0276b@nixpkgs.nixlore.dev>
In-Reply-To: <576865@nixpkgs.nixlore.dev>
References: <576865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576865/commits/f8a7b9a0276bcd103c9692c4e0243b711e6f88ef
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://www.php.net/ChangeLog-8.php#8.3.36
(cherry picked from commit 8122eb15f960d1e04ab982e4ee971c374133a1e8)
---
 pkgs/development/interpreters/php/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index 64bf8a42554b..24891fa856a1 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -73,8 +73,8 @@ in
     hash = "sha256-D0Pv0awk1PkAAsjU1XC/TE1Z+hQxO/JwqujPBNnf3vM=";
   };
   php83 = mkPhp {
-    version = "8.3.35";
-    hash = "sha256-4nnZ7JDZvKuQDRRoFuWxHT6JJLgOK6NsfX2ufXHcvy0=";
+    version = "8.3.36";
+    hash = "sha256-RvS0XjaI7SsYGQFae1MsFbUcwFW907E/0A3f7r7tzV8=";
   };
   php84 = mkPhp {
     version = "8.4.26";
