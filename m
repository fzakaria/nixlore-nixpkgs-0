From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.exrex: 0.11.0 -> 0.12.0
Date: Sat, 05 Sep 2026 10:37:41 +0000
Message-ID: <560154.patch.034ca332ef6e@nixpkgs.nixlore.dev>
In-Reply-To: <560154@nixpkgs.nixlore.dev>
References: <560154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560154/commits/034ca332ef6e10cf97781173582215a07a0ee36e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/exrex/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/exrex/default.nix b/pkgs/development/python-modules/exrex/default.nix
index c293423d0519..db55b700bb13 100644
--- a/pkgs/development/python-modules/exrex/default.nix
+++ b/pkgs/development/python-modules/exrex/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage rec {
   pname = "exrex";
-  version = "0.11.0";
+  version = "0.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
