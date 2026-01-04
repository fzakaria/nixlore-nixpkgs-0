From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python313Packages.whey: add changelog to meta
Date: Sun, 04 Jan 2026 02:30:01 +0000
Message-ID: <476764.patch.0cd78a32fc78@nixpkgs.nixlore.dev>
In-Reply-To: <476764@nixpkgs.nixlore.dev>
References: <476764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476764/commits/0cd78a32fc783c45f86941d3ddeffa8fdf5f5d05
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/whey/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/whey/default.nix b/pkgs/development/python-modules/whey/default.nix
index 415bd2a09023..894572461032 100644
--- a/pkgs/development/python-modules/whey/default.nix
+++ b/pkgs/development/python-modules/whey/default.nix
@@ -76,6 +76,7 @@ buildPythonPackage rec {
   meta = {
     description = "Simple Python wheel builder for simple projects";
     homepage = "https://github.com/repo-helper/whey";
+    changelog = "https://github.com/repo-helper/whey/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ tyberius-prime ];
   };
