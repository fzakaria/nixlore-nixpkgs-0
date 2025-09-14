From: "mib" <mib@kanp.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pgformatter: 5.6 -> 5.8
Date: Sun, 14 Sep 2025 19:22:16 +0000
Message-ID: <442981.patch.1d82c69f5201@nixpkgs.nixlore.dev>
In-Reply-To: <442981@nixpkgs.nixlore.dev>
References: <442981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442981/commits/1d82c69f5201ee51edf31f0aac5d454cda39dae3
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pgformatter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pg/pgformatter/package.nix b/pkgs/by-name/pg/pgformatter/package.nix
index bf5cb923c99b..a84ff2d716ff 100644
--- a/pkgs/by-name/pg/pgformatter/package.nix
+++ b/pkgs/by-name/pg/pgformatter/package.nix
@@ -9,13 +9,13 @@
 
 perlPackages.buildPerlPackage rec {
   pname = "pgformatter";
-  version = "5.6";
+  version = "5.8";
 
   src = fetchFromGitHub {
     owner = "darold";
     repo = "pgFormatter";
     rev = "v${version}";
-    hash = "sha256-EJLAP1uBmWxWEsdLJYTuViMv4o0iEi2fqy79ixyRijU=";
+    hash = "sha256-m9xVzov0KtWLfC+24YBiE7UFaLqpwpzOyXpjMPHuito=";
   };
 
   outputs = [ "out" ];
