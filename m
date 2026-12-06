From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] koodousfinder: 0.1.0 -> 0.3.0
Date: Sun, 06 Dec 2026 17:10:15 +0000
Message-ID: <598373.patch.2635f3562abf@nixpkgs.nixlore.dev>
In-Reply-To: <598373@nixpkgs.nixlore.dev>
References: <598373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598373/commits/2635f3562abfda6a2603eca5f5793386f9d68490
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/koodousfinder/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ko/koodousfinder/package.nix b/pkgs/by-name/ko/koodousfinder/package.nix
index 7e987f65c3dc..04e783bf5f07 100644
--- a/pkgs/by-name/ko/koodousfinder/package.nix
+++ b/pkgs/by-name/ko/koodousfinder/package.nix
@@ -6,7 +6,7 @@
 
 python3.pkgs.buildPythonApplication {
   pname = "koodousfinder";
-  version = "0.1.0";
+  version = "0.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
