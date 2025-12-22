From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pomegranate: correct src.version
Date: Mon, 22 Dec 2025 15:41:12 +0000
Message-ID: <473336.patch.2d79c145206c@nixpkgs.nixlore.dev>
In-Reply-To: <473336@nixpkgs.nixlore.dev>
References: <473336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473336/commits/2d79c145206ca4a535f755e3d3a4206c358fd25a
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
