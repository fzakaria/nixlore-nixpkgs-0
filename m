From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] adidnsdump: 1.4.0 -> 1.6.0
Date: Mon, 09 Nov 2026 09:28:54 +0000
Message-ID: <585334.patch.50dd0c4e2ae1@nixpkgs.nixlore.dev>
In-Reply-To: <585334@nixpkgs.nixlore.dev>
References: <585334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585334/commits/50dd0c4e2ae153f9f6b573c942f6b373e6d32b26
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/dirkjanm/adidnsdump/releases/tag/v1.6.0
---
 pkgs/by-name/ad/adidnsdump/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ad/adidnsdump/package.nix b/pkgs/by-name/ad/adidnsdump/package.nix
index e79814dbe4f5..2a581a0e40a6 100644
--- a/pkgs/by-name/ad/adidnsdump/package.nix
+++ b/pkgs/by-name/ad/adidnsdump/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "adidnsdump";
-  version = "1.4.0";
+  version = "1.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dirkjanm";
     repo = "adidnsdump";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gKOIZuXYm8ltaajmOZXulPX5dI4fWz4xiZ8W0kPpcRk=";
+    hash = "sha256-9RUixcQ8l9EqHZQ3Hy+80AtLX+xZ7fdYcINMq7jCg70=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
@@ -21,6 +21,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   dependencies = with python3.pkgs; [
     impacket
     ldap3
+    ldap3-ad-auth
   ];
 
   pythonImportsCheck = [ "adidnsdump" ];
