From: "Alhussein Khalil" <alhussein.khalil.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Added a line to the comment documenting changes.
Date: Mon, 21 Jul 2025 19:27:00 +0000
Message-ID: <427226.patch.bbdad73de254@nixpkgs.nixlore.dev>
In-Reply-To: <427226@nixpkgs.nixlore.dev>
References: <427226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427226/commits/bbdad73de2547085b6c741db7d2ae34f94dceecf
X-GitHub-Login: los-ak4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 2ad4978c3abd..2cf0f2c5de17 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3237,6 +3237,7 @@ with haskellLib;
 
   # 2025-7-21: Jailbreak to relax bounds lens <5.3, megaparsec <9.7.
   # The test suite does not know how to find the 'smh' binary. (Expects a ./smh executable.)
+  # Test files are not included in installation tar, so fetch them from GitHub repo.
   smh = overrideCabal (drv: {
     src = pkgs.fetchFromGitHub {
       owner = "DanRyba253";
