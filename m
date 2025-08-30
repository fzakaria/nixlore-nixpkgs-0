From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hekatomb: 1.5.14-unstable-2024-02-14 -> 1.5.2
Date: Sat, 30 Aug 2025 18:39:57 +0000
Message-ID: <438697.patch.98f34fdfab56@nixpkgs.nixlore.dev>
In-Reply-To: <438697@nixpkgs.nixlore.dev>
References: <438697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438697/commits/98f34fdfab5633582ef199ebb6440d208d72fca3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hekatomb/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/hekatomb/package.nix b/pkgs/by-name/he/hekatomb/package.nix
index 0647e9a26cba..f9ac0c8f6486 100644
--- a/pkgs/by-name/he/hekatomb/package.nix
+++ b/pkgs/by-name/he/hekatomb/package.nix
@@ -6,7 +6,7 @@
 
 python3.pkgs.buildPythonApplication {
   pname = "hekatomb";
-  version = "1.5.14-unstable-2024-02-14";
+  version = "1.5.2";
   pyproject = true;
 
   src = fetchFromGitHub {
