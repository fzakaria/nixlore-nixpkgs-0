From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] pretix.plugins.passbook: 1.14.0 -> 1.14.1
Date: Mon, 30 Mar 2026 14:31:46 +0000
Message-ID: <505020.patch.23b609909da6@nixpkgs.nixlore.dev>
In-Reply-To: <505020@nixpkgs.nixlore.dev>
References: <505020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505020/commits/23b609909da6663093db9accdf5ebbf05a16b024
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pretix/pretix-passbook/compare/v1.14.0...v1.14.1
---
 pkgs/by-name/pr/pretix/plugins/passbook/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/pretix/plugins/passbook/package.nix b/pkgs/by-name/pr/pretix/plugins/passbook/package.nix
index 540159166d9b..8cf87c5c4549 100644
--- a/pkgs/by-name/pr/pretix/plugins/passbook/package.nix
+++ b/pkgs/by-name/pr/pretix/plugins/passbook/package.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "pretix-passbook";
-  version = "1.14.0";
+  version = "1.14.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pretix";
     repo = "pretix-passbook";
     rev = "v${version}";
-    hash = "sha256-Qy9VQBhC6SvLqmQvf4nVFhHPRNYDn1W6eEdCOGbD0y8=";
+    hash = "sha256-cTXgDr845TGMGWr9bSaFvRPQ0GynXn3CVnZxcf96orc=";
   };
 
   patches = [
