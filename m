From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reindeer: 2026.01.12.00 -> 2026.01.19.00
Date: Fri, 23 Jan 2026 06:49:02 +0000
Message-ID: <482944.patch.da27e2f10031@nixpkgs.nixlore.dev>
In-Reply-To: <482944@nixpkgs.nixlore.dev>
References: <482944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482944/commits/da27e2f10031a5a078a66390affdf47291b5c751
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reindeer/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/reindeer/package.nix b/pkgs/by-name/re/reindeer/package.nix
index 162b1a203ebf..9651f5b863ed 100644
--- a/pkgs/by-name/re/reindeer/package.nix
+++ b/pkgs/by-name/re/reindeer/package.nix
@@ -9,7 +9,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "reindeer";
-  version = "2026.01.12.00";
+  version = "2026.01.19.00";
 
   src = fetchFromGitHub {
     owner = "facebookincubator";
