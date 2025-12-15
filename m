From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/20] python3Packages.pomegranate: correct src.version
Date: Mon, 15 Dec 2025 23:15:31 +0000
Message-ID: <471180.patch.989ba22fced5@nixpkgs.nixlore.dev>
In-Reply-To: <471180@nixpkgs.nixlore.dev>
References: <471180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471180/commits/989ba22fced5aab45d8b3886c2c88edddfcedda5
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pomegranate/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pomegranate/default.nix b/pkgs/development/python-modules/pomegranate/default.nix
index 5c2fab375a15..c161e1553688 100644
--- a/pkgs/development/python-modules/pomegranate/default.nix
+++ b/pkgs/development/python-modules/pomegranate/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "pomegranate";
-  version = "1.1.2";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
