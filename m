From: "Pascal Dietrich" <pascal.1.dietrich@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tauno-monitor: 0.2.11 -> 0.2.13
Date: Sat, 02 Aug 2025 23:31:22 +0000
Message-ID: <430493.patch.9718b7f571ab@nixpkgs.nixlore.dev>
In-Reply-To: <430493@nixpkgs.nixlore.dev>
References: <430493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430493/commits/9718b7f571aba80b9f3d721560daeaca3ae0773e
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tauno-monitor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tauno-monitor/package.nix b/pkgs/by-name/ta/tauno-monitor/package.nix
index 4a3f9f16d348..464a12b073d9 100644
--- a/pkgs/by-name/ta/tauno-monitor/package.nix
+++ b/pkgs/by-name/ta/tauno-monitor/package.nix
@@ -13,14 +13,14 @@
 }:
 python3Packages.buildPythonApplication rec {
   pname = "tauno-monitor";
-  version = "0.2.11";
+  version = "0.2.13";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "taunoe";
     repo = "tauno-monitor";
     tag = "v${version}";
-    hash = "sha256-FoNn+A0zqFf/Nl0MrK9/X5mwaq8mJBRH0uGnemDC0is=";
+    hash = "sha256-DAP+ddWD0K6EpK7OpO0ErnECS7293nPJpE2B8PWopyU=";
   };
 
   nativeBuildInputs = [
