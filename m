From: "Bruno Bigras" <24027+bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gamma-launcher: 2.6 -> 3.0
Date: Wed, 25 Feb 2026 18:56:00 +0000
Message-ID: <494117.patch.86e197e74769@nixpkgs.nixlore.dev>
In-Reply-To: <494117@nixpkgs.nixlore.dev>
References: <494117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494117/commits/86e197e7476943dd0419e949ef8a1b1f43306741
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gamma-launcher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ga/gamma-launcher/package.nix b/pkgs/by-name/ga/gamma-launcher/package.nix
index 871b52c1a3fb..03cba4cc5af9 100644
--- a/pkgs/by-name/ga/gamma-launcher/package.nix
+++ b/pkgs/by-name/ga/gamma-launcher/package.nix
@@ -16,14 +16,14 @@ let
 in
 python3Packages.buildPythonApplication rec {
   pname = "gamma-launcher";
-  version = "2.6";
+  version = "3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Mord3rca";
     repo = "gamma-launcher";
     tag = "v${version}";
-    hash = "sha256-QegptRWMUKpkzsHBdT6KlyyWpmrIuvcyCRvWT9Te3DQ=";
+    hash = "sha256-bvlNmpl2L9MAhZMyHwosXrypH1CQrSI1RQwo+sXO7/w=";
   };
 
   build-system = [ python3Packages.setuptools ];
