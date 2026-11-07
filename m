From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diffoscope: 335 -> 337
Date: Sat, 07 Nov 2026 14:44:41 +0000
Message-ID: <584520.patch.768cd448fe52@nixpkgs.nixlore.dev>
In-Reply-To: <584520@nixpkgs.nixlore.dev>
References: <584520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584520/commits/768cd448fe52841cc4722dbe18fd38ee37a8eee6
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://diffoscope.org/news/diffoscope-337-released/
---
 pkgs/by-name/di/diffoscope/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/diffoscope/package.nix b/pkgs/by-name/di/diffoscope/package.nix
index 50a92830e0aa..5ca385f2efc3 100644
--- a/pkgs/by-name/di/diffoscope/package.nix
+++ b/pkgs/by-name/di/diffoscope/package.nix
@@ -112,12 +112,12 @@ in
 # Note: when upgrading this package, please run the list-missing-tools.sh script as described below!
 python.pkgs.buildPythonApplication rec {
   pname = "diffoscope";
-  version = "335";
+  version = "337";
   pyproject = true;
 
   src = fetchurl {
     url = "https://diffoscope.org/archive/diffoscope-${version}.tar.bz2";
-    hash = "sha256-p75RLa6IHlUqBlkp/lQT8LCZUUQrM9TGuhlC5HB2mwg=";
+    hash = "sha256-6rE7X0nx5vdRsV8VBDtA1mrZnykjAfjpfPzJP/RYDh8=";
   };
 
   outputs = [
