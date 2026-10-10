From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gftools: 0.10.0 -> 0.10.1
Date: Sat, 10 Oct 2026 14:29:57 +0000
Message-ID: <572510.patch.58581c75ab43@nixpkgs.nixlore.dev>
In-Reply-To: <572510@nixpkgs.nixlore.dev>
References: <572510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572510/commits/58581c75ab4357194d6378773abd196d48a67fcd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gftools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gftools/default.nix b/pkgs/development/python-modules/gftools/default.nix
index 59cda67f516c..aa7ba1c30878 100644
--- a/pkgs/development/python-modules/gftools/default.nix
+++ b/pkgs/development/python-modules/gftools/default.nix
@@ -60,7 +60,7 @@ let
 in
 buildPythonPackage rec {
   pname = "gftools";
-  version = "0.10.0";
+  version = "0.10.1";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -69,7 +69,7 @@ buildPythonPackage rec {
     owner = "googlefonts";
     repo = "gftools";
     tag = "v${version}";
-    hash = "sha256-EpEMvHoSuuptVu/GVk+RFmxa0jE3acg9KUYtUrodHOs=";
+    hash = "sha256-e37tuKa/uC6I0KwxSO2xz98pVVY2mLlJe0FsjHqL8xk=";
   };
 
   postPatch = ''
