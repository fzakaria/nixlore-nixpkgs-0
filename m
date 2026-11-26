From: =?utf-8?q?Manuel_B=C3=A4renz?= <mbaerenz@heilmannsoftware.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.git-annex: fix source hash
Date: Thu, 26 Nov 2026 09:28:57 +0000
Message-ID: <593513.patch.271b11d51bd6@nixpkgs.nixlore.dev>
In-Reply-To: <593513@nixpkgs.nixlore.dev>
References: <593513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593513/commits/271b11d51bd657fac1922a4986f4b10686809dc8
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 623b62de28cc..9d91168d399f 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -744,7 +744,7 @@ with haskellLib;
             name = "git-annex-${super.git-annex.version}-src";
             url = "git://git-annex.branchable.com/";
             tag = super.git-annex.version;
-            sha256 = "sha256-eMOsguPJSiBYLBPUM8Ck7uXDt6sLwjXJRjx/p9MtIdI=";
+            sha256 = "sha256-/taF59kwn3CYcSzD7xg4XJWdUMFXnWt8OCD4v/Q2veQ=";
             # delete android and Android directories which cause issues on
             # darwin (case insensitive directory). Since we don't need them
             # during the build process, we can delete it to prevent a hash
