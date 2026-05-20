From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.doublemetaphone: 1.2i -> 1.2
Date: Wed, 20 May 2026 09:04:48 +0000
Message-ID: <522187.patch.d5ae4f345280@nixpkgs.nixlore.dev>
In-Reply-To: <522187@nixpkgs.nixlore.dev>
References: <522187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522187/commits/d5ae4f3452803b95c1248f821b0268f4163e5980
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
