From: "Martin Weinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "parsedmarc: 8.18.6 -> 6.18.7"
Date: Thu, 04 Dec 2025 16:07:20 +0000
Message-ID: <467864.patch.96a765e5253d@nixpkgs.nixlore.dev>
In-Reply-To: <467864@nixpkgs.nixlore.dev>
References: <467864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467864/commits/96a765e5253dc726dde0bf85943c594a204e5fc4
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/parsedmarc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/parsedmarc/default.nix b/pkgs/development/python-modules/parsedmarc/default.nix
index 45ed7d0f1636..3a9252f15d06 100644
--- a/pkgs/development/python-modules/parsedmarc/default.nix
+++ b/pkgs/development/python-modules/parsedmarc/default.nix
@@ -48,14 +48,14 @@ let
 in
 buildPythonPackage rec {
   pname = "parsedmarc";
-  version = "6.18.7";
+  version = "8.18.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "domainaware";
     repo = "parsedmarc";
     tag = version;
-    hash = "sha256-AjRYd3uN76Zl7IEXqFK+qssAvuS+TbT+mZL+pPlxDwc=";
+    hash = "sha256-wwncnkZnd8GsjvwsuJEgFYCtapzGYYcVBRYoJ1cwVEw=";
   };
 
   build-system = [
