From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.click-repl: 0.3.0-unstable-2026-03-26 -> 0.3.0
Date: Sat, 11 Jul 2026 16:13:00 +0000
Message-ID: <540795.patch.f82a45d78580@nixpkgs.nixlore.dev>
In-Reply-To: <540795@nixpkgs.nixlore.dev>
References: <540795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540795/commits/f82a45d78580ef543b8c56246c7c7de77396c18f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/click-repl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/click-repl/default.nix b/pkgs/development/python-modules/click-repl/default.nix
index 5dffa0168649..f24a074c3cc3 100644
--- a/pkgs/development/python-modules/click-repl/default.nix
+++ b/pkgs/development/python-modules/click-repl/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "click-repl";
-  version = "0.3.0-unstable-2026-03-26";
+  version = "0.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
