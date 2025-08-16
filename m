From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] python313Packages.httpie: use src.tag
Date: Sat, 16 Aug 2025 11:10:05 +0000
Message-ID: <434200.patch.14ef07187281@nixpkgs.nixlore.dev>
In-Reply-To: <434200@nixpkgs.nixlore.dev>
References: <434200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434200/commits/14ef07187281b1f7e9412daa23ff208fc829663f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/httpie/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/httpie/default.nix b/pkgs/development/python-modules/httpie/default.nix
index a1c3da178f71..fdeb3cd7781c 100644
--- a/pkgs/development/python-modules/httpie/default.nix
+++ b/pkgs/development/python-modules/httpie/default.nix
@@ -115,7 +115,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Command line HTTP client whose goal is to make CLI human-friendly";
     homepage = "https://httpie.org/";
-    changelog = "https://github.com/httpie/httpie/blob/${version}/CHANGELOG.md";
+    changelog = "https://github.com/httpie/httpie/blob/${src.tag}/CHANGELOG.md";
     license = licenses.bsd3;
     maintainers = with maintainers; [
       antono
