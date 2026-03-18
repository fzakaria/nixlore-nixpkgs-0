From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-genai: 1.66.0 -> 1.68.0
Date: Wed, 18 Mar 2026 08:11:22 +0000
Message-ID: <500957.patch.1ce1dcfb4861@nixpkgs.nixlore.dev>
In-Reply-To: <500957@nixpkgs.nixlore.dev>
References: <500957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500957/commits/1ce1dcfb4861e39969fc808ba4cc75f92c01980f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/google-genai/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/google-genai/default.nix b/pkgs/development/python-modules/google-genai/default.nix
index 22dfe4b5b2b1..5d9663a26b09 100644
--- a/pkgs/development/python-modules/google-genai/default.nix
+++ b/pkgs/development/python-modules/google-genai/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "google-genai";
-  version = "1.66.0";
+  version = "1.68.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "googleapis";
     repo = "python-genai";
     tag = "v${version}";
-    hash = "sha256-UNaJzxTFzMEa43oRYr1QqtktpggdXYSPFdkhd3qRLlw=";
+    hash = "sha256-uHF0BWOZij7fdU4FFlxg9k3UVZ38dP1PAlIjg8LfrjY=";
   };
 
   build-system = [
