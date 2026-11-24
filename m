From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.spacy: 3.8.19 -> 3.8.20
Date: Tue, 24 Nov 2026 19:10:15 +0000
Message-ID: <592682.patch.8b29b5f5ed3f@nixpkgs.nixlore.dev>
In-Reply-To: <592682@nixpkgs.nixlore.dev>
References: <592682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592682/commits/8b29b5f5ed3f2d20044de5bac36f9cd9fd5b42d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spacy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/spacy/default.nix b/pkgs/development/python-modules/spacy/default.nix
index d6376f9bd5e7..339066bcf76b 100644
--- a/pkgs/development/python-modules/spacy/default.nix
+++ b/pkgs/development/python-modules/spacy/default.nix
@@ -49,14 +49,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "spacy";
-  version = "3.8.19";
+  version = "3.8.20";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "explosion";
     repo = "spaCy";
     tag = "release-v${finalAttrs.version}";
-    hash = "sha256-NpW6QrtmG/2X6AVWBw0W+P38ZcXOfESYAdy8N6VMirc=";
+    hash = "sha256-Yrtu0pA/SuWcZ4t95InnzlRWRZpQ6pP2f/hpfd0c+QI=";
   };
 
   build-system = [
