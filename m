From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/50] python3Packages.salmon-mail: fix hash mismatch error
Date: Tue, 16 Dec 2025 02:20:21 +0000
Message-ID: <471221.patch.d5cffdfe96b9@nixpkgs.nixlore.dev>
In-Reply-To: <471221@nixpkgs.nixlore.dev>
References: <471221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471221/commits/d5cffdfe96b9630e8fd22519aa4b15c238f189c2
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/salmon-mail/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/salmon-mail/default.nix b/pkgs/development/python-modules/salmon-mail/default.nix
index 49e9a3fc2fae..129d1347fdbc 100644
--- a/pkgs/development/python-modules/salmon-mail/default.nix
+++ b/pkgs/development/python-modules/salmon-mail/default.nix
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "moggers87";
     repo = "salmon";
     tag = version;
-    hash = "sha256-ysBO/ridfy7YPoTsVwAxar9UvfM/qxrx2dp0EtDNLvE=";
+    hash = "sha256-QKuXrwe0q14AcsCOEQqFNCzXBZgGvlUa5CtuAiYJEM0=";
   };
 
   nativeCheckInputs = [
