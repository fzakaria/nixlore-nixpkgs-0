From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protontricks: 1.15.1 -> 1.15.2
Date: Mon, 30 Nov 2026 14:49:39 +0000
Message-ID: <595596.patch.20a45ff5af9a@nixpkgs.nixlore.dev>
In-Reply-To: <595596@nixpkgs.nixlore.dev>
References: <595596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595596/commits/20a45ff5af9ad06421ff532b8a68b06460f124d3
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/protontricks/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/protontricks/package.nix b/pkgs/by-name/pr/protontricks/package.nix
index 1998275286ba..9e69231ad518 100644
--- a/pkgs/by-name/pr/protontricks/package.nix
+++ b/pkgs/by-name/pr/protontricks/package.nix
@@ -31,14 +31,14 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "protontricks";
-  version = "1.15.1";
+  version = "1.15.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Matoking";
     repo = "protontricks";
     tag = finalAttrs.version;
-    hash = "sha256-3AS/19bhQhQjgt7a5/RDS0lvfRa6Ex8OI93e1v0pmyg=";
+    hash = "sha256-2QGNnKXQtcbW1/WBrfdHBGn8+mjNUem9EePzNo29MMo=";
   };
 
   patches = [
