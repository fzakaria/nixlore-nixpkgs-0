From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyisy: 3.7.0 -> 3.8.0
Date: Sat, 24 Oct 2026 13:56:33 +0000
Message-ID: <578327.patch.f1999ae3dd81@nixpkgs.nixlore.dev>
In-Reply-To: <578327@nixpkgs.nixlore.dev>
References: <578327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578327/commits/f1999ae3dd815dd4fc3ae609274eb2921263aec0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyisy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyisy/default.nix b/pkgs/development/python-modules/pyisy/default.nix
index e9f03af80f26..5cfc51c3aab5 100644
--- a/pkgs/development/python-modules/pyisy/default.nix
+++ b/pkgs/development/python-modules/pyisy/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "pyisy";
-  version = "3.7.0";
+  version = "3.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "automicus";
     repo = "PyISY";
     tag = "v${version}";
-    hash = "sha256-4mNG3dcDOuhRXSAN8FiKgxAdf7Yt04L+60luJ3FzKMQ=";
+    hash = "sha256-edrZFJYAbV9ImjWak9Ly+YWTXpQc5uHyOMOXbq9WOvA=";
   };
 
   postPatch = ''
