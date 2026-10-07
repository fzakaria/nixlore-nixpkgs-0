From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cfripper: 1.21.2 -> 1.22.0
Date: Wed, 07 Oct 2026 15:58:32 +0000
Message-ID: <571380.patch.e8ee2f3df8fc@nixpkgs.nixlore.dev>
In-Reply-To: <571380@nixpkgs.nixlore.dev>
References: <571380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571380/commits/e8ee2f3df8fcb295087a3de0fdd1cfd2dc7dda30
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cf/cfripper/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cf/cfripper/package.nix b/pkgs/by-name/cf/cfripper/package.nix
index 47821c07c28c..787d9369b497 100644
--- a/pkgs/by-name/cf/cfripper/package.nix
+++ b/pkgs/by-name/cf/cfripper/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "cfripper";
-  version = "1.21.2";
+  version = "1.22.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Skyscanner";
     repo = "cfripper";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-78CC57i/1mW8UpGsrd+oYhY6xKz0tCpwz5THjGNs0rE=";
+    hash = "sha256-mLV2WYMEJkoZ9dECcZUuAqiqj7OQqA/l9LczPF+ZAys=";
   };
 
   pythonRelaxDeps = [
