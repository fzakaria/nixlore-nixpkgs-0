From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] searxng: 0-unstable-2025-08-20 -> 0-unstable-2025-08-29
Date: Sat, 30 Aug 2025 02:18:30 +0000
Message-ID: <438484.patch.17a8316061c8@nixpkgs.nixlore.dev>
In-Reply-To: <438484@nixpkgs.nixlore.dev>
References: <438484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438484/commits/17a8316061c83af23a1aa4b14d9a814b6abc2fab
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/searxng/searxng/compare/41a4a3e224f5fa90522253da4236dd9a6f4083cb...b8085d27aca35b3c60ef50bf0683018d6a6b51b3
---
 pkgs/by-name/se/searxng/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/se/searxng/package.nix b/pkgs/by-name/se/searxng/package.nix
index 7ec3c8e430cf..21f265ff3721 100644
--- a/pkgs/by-name/se/searxng/package.nix
+++ b/pkgs/by-name/se/searxng/package.nix
@@ -13,14 +13,14 @@ in
 python.pkgs.toPythonModule (
   python.pkgs.buildPythonApplication rec {
     pname = "searxng";
-    version = "0-unstable-2025-08-20";
+    version = "0-unstable-2025-08-29";
     pyproject = true;
 
     src = fetchFromGitHub {
       owner = "searxng";
       repo = "searxng";
-      rev = "41a4a3e224f5fa90522253da4236dd9a6f4083cb";
-      hash = "sha256-NJ8B7P03pzkQYObLANOEUU+B9VLYXTLlZP2X3WoXpYM=";
+      rev = "b8085d27aca35b3c60ef50bf0683018d6a6b51b3";
+      hash = "sha256-kBToxtvuWFZ3ZSLj2Mxb+7zDabpZJX9JC0msKkIy/fE=";
     };
 
     nativeBuildInputs = with python.pkgs; [ pythonRelaxDepsHook ];
@@ -31,10 +31,9 @@ python.pkgs.toPythonModule (
 
     pythonRelaxDeps = [
       "certifi"
+      "flask"
       "httpx-socks"
       "lxml"
-      "pygments"
-      "valkey"
     ];
 
     preBuild =
