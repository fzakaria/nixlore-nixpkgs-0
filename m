From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.billiard: 4.2.4 -> 4.3.2
Date: Sat, 19 Sep 2026 22:51:59 +0000
Message-ID: <565064.patch.953c3452bfd8@nixpkgs.nixlore.dev>
In-Reply-To: <565064@nixpkgs.nixlore.dev>
References: <565064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565064/commits/953c3452bfd84e7d019a14b4cec3198a6a464cd4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/billiard/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/billiard/default.nix b/pkgs/development/python-modules/billiard/default.nix
index 4613f532450a..442ba0341811 100644
--- a/pkgs/development/python-modules/billiard/default.nix
+++ b/pkgs/development/python-modules/billiard/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "billiard";
-  version = "4.2.4";
+  version = "4.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "celery";
     repo = "billiard";
     tag = "v${version}";
-    hash = "sha256-7DwS3fdYhMNVYR0RIoMFyxNpj56VrGlbF4mIgLKPrOQ=";
+    hash = "sha256-J92LcZvg6rqw+s1Ph5W6Y1/W4VBiyr0EIqgXknMEcsQ=";
   };
 
   build-system = [ setuptools ];
