From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] subcat: 1.6.0-unstable-2026-06-28 -> 1.6.0
Date: Sat, 11 Jul 2026 06:59:04 +0000
Message-ID: <540645.patch.791bff826e7d@nixpkgs.nixlore.dev>
In-Reply-To: <540645@nixpkgs.nixlore.dev>
References: <540645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540645/commits/791bff826e7dc39288af12235aaa727e874212ce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/subcat/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/su/subcat/package.nix b/pkgs/by-name/su/subcat/package.nix
index ed45fe752c85..317a6438a43d 100644
--- a/pkgs/by-name/su/subcat/package.nix
+++ b/pkgs/by-name/su/subcat/package.nix
@@ -6,7 +6,7 @@
 
 python3.pkgs.buildPythonApplication {
   pname = "subcat";
-  version = "1.6.0-unstable-2026-06-28";
+  version = "1.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
