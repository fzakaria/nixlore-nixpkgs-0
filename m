From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scspell: 2.3.0-unstable-2025-04-06 -> 2.3
Date: Wed, 25 Feb 2026 20:12:08 +0000
Message-ID: <494139.patch.319803c656b4@nixpkgs.nixlore.dev>
In-Reply-To: <494139@nixpkgs.nixlore.dev>
References: <494139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494139/commits/319803c656b452716503a82e1afe88590aeaff0a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scspell/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/scspell/default.nix b/pkgs/development/python-modules/scspell/default.nix
index 79483166de88..0577245a0f09 100644
--- a/pkgs/development/python-modules/scspell/default.nix
+++ b/pkgs/development/python-modules/scspell/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage {
   pname = "scspell";
-  version = "2.3.0-unstable-2025-04-06";
+  version = "2.3";
   pyproject = true;
 
   src = fetchFromGitHub {
