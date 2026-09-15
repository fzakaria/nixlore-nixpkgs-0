From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hashid: 3.1.4-unstable-2015-03-17 -> 3.1.4
Date: Tue, 15 Sep 2026 13:17:12 +0000
Message-ID: <563580.patch.b4bdc6ebca3b@nixpkgs.nixlore.dev>
In-Reply-To: <563580@nixpkgs.nixlore.dev>
References: <563580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563580/commits/b4bdc6ebca3b9f0acf1a54490dbf5e5962006b4c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hashid/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/hashid/package.nix b/pkgs/by-name/ha/hashid/package.nix
index a8c655016e5c..61cdb3dda218 100644
--- a/pkgs/by-name/ha/hashid/package.nix
+++ b/pkgs/by-name/ha/hashid/package.nix
@@ -6,7 +6,7 @@
 
 python3Packages.buildPythonApplication {
   pname = "hashid";
-  version = "3.1.4-unstable-2015-03-17";
+  version = "3.1.4";
   pyproject = true;
 
   src = fetchFromGitHub {
