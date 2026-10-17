From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] subcat: 1.6.0 -> 1.6.1
Date: Sat, 17 Oct 2026 02:31:11 +0000
Message-ID: <575092.patch.30fbe3535b4a@nixpkgs.nixlore.dev>
In-Reply-To: <575092@nixpkgs.nixlore.dev>
References: <575092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575092/commits/30fbe3535b4a1827e6f98edc2457937fa8c30b35
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/subcat/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/su/subcat/package.nix b/pkgs/by-name/su/subcat/package.nix
index 317a6438a43d..3261994a29cd 100644
--- a/pkgs/by-name/su/subcat/package.nix
+++ b/pkgs/by-name/su/subcat/package.nix
@@ -6,7 +6,7 @@
 
 python3.pkgs.buildPythonApplication {
   pname = "subcat";
-  version = "1.6.0";
+  version = "1.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
