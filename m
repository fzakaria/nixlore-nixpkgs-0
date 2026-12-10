From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.togrill-bluetooth: 0.9.0 -> 0.10.0
Date: Thu, 10 Dec 2026 22:00:13 +0000
Message-ID: <600517.patch.f214d592077f@nixpkgs.nixlore.dev>
In-Reply-To: <600517@nixpkgs.nixlore.dev>
References: <600517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600517/commits/f214d592077f234b489cc94e55a09b6c747cb792
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/togrill-bluetooth/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/togrill-bluetooth/default.nix b/pkgs/development/python-modules/togrill-bluetooth/default.nix
index 98fd343383e3..71b0179d65b4 100644
--- a/pkgs/development/python-modules/togrill-bluetooth/default.nix
+++ b/pkgs/development/python-modules/togrill-bluetooth/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "togrill-bluetooth";
-  version = "0.9.0";
+  version = "0.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "elupus";
     repo = "togrill-bluetooth";
     tag = version;
-    hash = "sha256-78q/BDUj//8td/kFJyJgkwDylciQ3xeR9FeFN9clzk8=";
+    hash = "sha256-WWcGD0rWjNf8DLJZleyFaHD79pkqiHBxlCDPHp/DzgE=";
   };
 
   build-system = [
