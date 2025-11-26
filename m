From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flashfocus: relax cffi dep
Date: Wed, 26 Nov 2025 00:11:50 +0000
Message-ID: <465098.patch.3b69cb78076e@nixpkgs.nixlore.dev>
In-Reply-To: <465098@nixpkgs.nixlore.dev>
References: <465098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465098/commits/3b69cb78076ece8c78e06564bbda7ee21007d226
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8e52649bc2be2541ed7b3a9d2da96d86739bc9de)
---
 pkgs/by-name/fl/flashfocus/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fl/flashfocus/package.nix b/pkgs/by-name/fl/flashfocus/package.nix
index 1668b2611fb5..fbc50c1eec05 100644
--- a/pkgs/by-name/fl/flashfocus/package.nix
+++ b/pkgs/by-name/fl/flashfocus/package.nix
@@ -38,6 +38,7 @@ python3Packages.buildPythonApplication rec {
   pythonRelaxDeps = [
     "pyyaml"
     "xcffib"
+    "cffi"
   ];
 
   propagatedBuildInputs = with python3Packages; [
