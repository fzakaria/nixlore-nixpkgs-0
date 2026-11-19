From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] php82: 8.2.35 -> 8.2.36
Date: Thu, 19 Nov 2026 14:18:21 +0000
Message-ID: <590478.patch.1cc6c594a832@nixpkgs.nixlore.dev>
In-Reply-To: <590478@nixpkgs.nixlore.dev>
References: <590478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590478/commits/1cc6c594a832410fdc99f8b45190c588ade6a7ad
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://www.php.net/ChangeLog-8.php#8.2.36

CVE-2026-129538
CVE-2026-129496
CVE-2026-129289
CVE-2026-129292
CVE-2026-129291
CVE-2026-128090
CVE-2026-126714
CVE-2026-115560
CVE-2026-15353
CVE-2026-129506
CVE-2026-128064
CVE-2026-127960
---
 pkgs/development/interpreters/php/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index 8e94357ad2e3..d4715f81c0ab 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -69,8 +69,8 @@ let
 in
 {
   php82 = mkPhp {
-    version = "8.2.35";
-    hash = "sha256-D0Pv0awk1PkAAsjU1XC/TE1Z+hQxO/JwqujPBNnf3vM=";
+    version = "8.2.36";
+    hash = "sha256-9DBrStpgJjfvNd8uD0qgWdVZlSvIeSbtdG+tKwp3e3I=";
   };
   php83 = mkPhp {
     version = "8.3.37";
