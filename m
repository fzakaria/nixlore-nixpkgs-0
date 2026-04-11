From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.socid-extractor: 0.0.27 -> 0.0.28
Date: Sat, 11 Apr 2026 05:13:57 +0000
Message-ID: <508846.patch.d8ebeb7399ab@nixpkgs.nixlore.dev>
In-Reply-To: <508846@nixpkgs.nixlore.dev>
References: <508846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508846/commits/d8ebeb7399ab052b9dd29afba06bee84c4898cbc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/socid-extractor/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/socid-extractor/default.nix b/pkgs/development/python-modules/socid-extractor/default.nix
index 52e8257356b5..a851a5ba55ab 100644
--- a/pkgs/development/python-modules/socid-extractor/default.nix
+++ b/pkgs/development/python-modules/socid-extractor/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "socid-extractor";
-  version = "0.0.27";
+  version = "0.0.28";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "soxoj";
     repo = "socid-extractor";
     tag = "v${version}";
-    hash = "sha256-oiXIxNvedEk+EufYzxhvRr8m+kuQRs0J62Yel5JLenQ=";
+    hash = "sha256-eLdJw2teMG/DlG8F8p3nm+L2+iY1zD2QbNHjWAyjtPY=";
   };
 
   pythonRelaxDeps = [ "beautifulsoup4" ];
