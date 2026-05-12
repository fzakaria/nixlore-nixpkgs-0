From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.doublemetaphone: 1.2i -> 1.2
Date: Tue, 12 May 2026 02:44:52 +0000
Message-ID: <519227.patch.607a3886b366@nixpkgs.nixlore.dev>
In-Reply-To: <519227@nixpkgs.nixlore.dev>
References: <519227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519227/commits/607a3886b3666221b007991143591f907d47e9bb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/doublemetaphone/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/doublemetaphone/default.nix b/pkgs/development/python-modules/doublemetaphone/default.nix
index a5fe45fea786..5994491b22f2 100644
--- a/pkgs/development/python-modules/doublemetaphone/default.nix
+++ b/pkgs/development/python-modules/doublemetaphone/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "doublemetaphone";
-  version = "1.2i";
+  version = "1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dedupeio";
     repo = "doublemetaphone";
     tag = "v${version}";
-    hash = "sha256-VPJqHxQHLiLSko+aJYTIgISluHPARgQN5pYWYxP9QKQ=";
+    hash = "sha256-uduTnqNZaVf1cteQTXk7i1nutpQIVkKYc+BhLSzwVDs=";
   };
 
   build-system = [
