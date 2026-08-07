From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] phytool: fix version date
Date: Fri, 07 Aug 2026 01:27:29 +0000
Message-ID: <550063.patch.a045a809efb9@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/a045a809efb98f623b5e44850c8340b0211c9c54
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/wkz/phytool/commit/bcf23b0261aa9f352ee4b944e30e3482158640a4 was made at 2024-06-14
---
 pkgs/by-name/ph/phytool/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ph/phytool/package.nix b/pkgs/by-name/ph/phytool/package.nix
index 9a19b0fa398c..2504c28b76b5 100644
--- a/pkgs/by-name/ph/phytool/package.nix
+++ b/pkgs/by-name/ph/phytool/package.nix
@@ -8,7 +8,7 @@ stdenv.mkDerivation {
   strictDeps = true;
 
   pname = "phytool";
-  version = "2-unstable-2024-07-14";
+  version = "2-unstable-2024-06-14";
 
   src = fetchFromGitHub {
     owner = "wkz";
