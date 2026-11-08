From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nbqa: 1.9.1 -> 1.10.0
Date: Sun, 08 Nov 2026 21:42:29 +0000
Message-ID: <585132.patch.ad68665de7af@nixpkgs.nixlore.dev>
In-Reply-To: <585132@nixpkgs.nixlore.dev>
References: <585132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585132/commits/ad68665de7afa30d2998df070304f54339c350c1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nbQA-dev/nbQA/compare/1.9.1...1.10.0

Changelog: https://nbqa.readthedocs.io/en/latest/history.html
---
 pkgs/by-name/nb/nbqa/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nb/nbqa/package.nix b/pkgs/by-name/nb/nbqa/package.nix
index fb9dcf48ccae..9047883188ce 100644
--- a/pkgs/by-name/nb/nbqa/package.nix
+++ b/pkgs/by-name/nb/nbqa/package.nix
@@ -16,14 +16,14 @@
 let
   nbqa = python3Packages.buildPythonApplication rec {
     pname = "nbqa";
-    version = "1.9.1";
+    version = "1.10.0";
     pyproject = true;
 
     src = fetchFromGitHub {
       owner = "nbQA-dev";
       repo = "nbQA";
       tag = version;
-      hash = "sha256-qVNJ8f8vUlTCi5DbvG70orcSnulH60UcI5iABtXYUog=";
+      hash = "sha256-UF9l9GrWRsHcxvAgcCw2WD0bJhplMQKVfB2PD57U6JY=";
     };
 
     build-system = with python3Packages; [
