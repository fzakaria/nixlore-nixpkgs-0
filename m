From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flexget: 3.20.6 -> 3.20.8
Date: Sat, 29 Aug 2026 06:51:01 +0000
Message-ID: <557617.patch.deaac738ca0d@nixpkgs.nixlore.dev>
In-Reply-To: <557617@nixpkgs.nixlore.dev>
References: <557617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557617/commits/deaac738ca0de2ccda904f0616f87e3b66526208
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flexget/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flexget/package.nix b/pkgs/by-name/fl/flexget/package.nix
index 0a2fb0cc0ea9..0d010f04f3d7 100644
--- a/pkgs/by-name/fl/flexget/package.nix
+++ b/pkgs/by-name/fl/flexget/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "flexget";
-  version = "3.20.6";
+  version = "3.20.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Flexget";
     repo = "Flexget";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VIHOT8dvr3lIQgkkCZg/d5KF5Kf12cfRfW0r4di2Sj0=";
+    hash = "sha256-Zi0Ve5Zfw01e/x4wrrRMERZ2FnSVhC8v+QGgfXICrV4=";
   };
 
   pythonRelaxDeps = true;
