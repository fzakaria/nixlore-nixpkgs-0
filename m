From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.keyboard: 0.13.5-unstable-2023-01-31 -> 0.13.5
Date: Fri, 06 Mar 2026 13:26:54 +0000
Message-ID: <497222.patch.8424a3be2a83@nixpkgs.nixlore.dev>
In-Reply-To: <497222@nixpkgs.nixlore.dev>
References: <497222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497222/commits/8424a3be2a835c3573f958250ba7db8da7ed0177
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/keyboard/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/keyboard/default.nix b/pkgs/development/python-modules/keyboard/default.nix
index 7d59269338c7..fe7a2d057602 100644
--- a/pkgs/development/python-modules/keyboard/default.nix
+++ b/pkgs/development/python-modules/keyboard/default.nix
@@ -9,7 +9,7 @@ buildPythonPackage {
   pname = "keyboard";
   # the commit tagged v0.13.5 on github actually has version 0.13.4,
   # and fetchPypi reports 404 error; very strange!
-  version = "0.13.5-unstable-2023-01-31";
+  version = "0.13.5";
 
   src = fetchFromGitHub {
     owner = "boppreh";
