From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.exrex: 0.11.0 -> 0.12.0
Date: Tue, 24 Feb 2026 23:19:28 +0000
Message-ID: <493838.patch.53b3162b8cdc@nixpkgs.nixlore.dev>
In-Reply-To: <493838@nixpkgs.nixlore.dev>
References: <493838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493838/commits/53b3162b8cdcedb016065d7f6ec56aa289af33be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/exrex/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/exrex/default.nix b/pkgs/development/python-modules/exrex/default.nix
index 9d65bf4a0717..a36d19da838e 100644
--- a/pkgs/development/python-modules/exrex/default.nix
+++ b/pkgs/development/python-modules/exrex/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage rec {
   pname = "exrex";
-  version = "0.11.0";
+  version = "0.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
