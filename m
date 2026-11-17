From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.greeclimate: 3.5.2 -> 4.3.2
Date: Tue, 17 Nov 2026 14:06:25 +0000
Message-ID: <589527.patch.63d21acc5f84@nixpkgs.nixlore.dev>
In-Reply-To: <589527@nixpkgs.nixlore.dev>
References: <589527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589527/commits/63d21acc5f8437a6996fba1ffe8426410d9d789b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/greeclimate/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/greeclimate/default.nix b/pkgs/development/python-modules/greeclimate/default.nix
index 7b39b778ff80..f1873960f776 100644
--- a/pkgs/development/python-modules/greeclimate/default.nix
+++ b/pkgs/development/python-modules/greeclimate/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "greeclimate";
-  version = "3.5.2";
+  version = "4.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cmroche";
     repo = "greeclimate";
     tag = "v${version}";
-    hash = "sha256-qtdMEN4zMAA28/Co+T9HDu7OuRjTMdTRXJnWPiwuTSY=";
+    hash = "sha256-2eHt1EyPiGqEmmCyWhbleq4SZ/KavJx5tTzDLNCPMec=";
   };
 
   pythonRelaxDeps = [ "pycryptodome" ];
