From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blink-qt: 7.1.3 -> 7.4.0
Date: Sun, 22 Nov 2026 17:46:53 +0000
Message-ID: <591794.patch.7d9b075d3872@nixpkgs.nixlore.dev>
In-Reply-To: <591794@nixpkgs.nixlore.dev>
References: <591794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591794/commits/7d9b075d38726d577dfc41842b06714aea80e46e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blink-qt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bl/blink-qt/package.nix b/pkgs/by-name/bl/blink-qt/package.nix
index 910020bf9da0..ccf75667b9ca 100644
--- a/pkgs/by-name/bl/blink-qt/package.nix
+++ b/pkgs/by-name/bl/blink-qt/package.nix
@@ -10,14 +10,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "blink-qt";
-  version = "7.1.3";
+  version = "7.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AGProjects";
     repo = "blink-qt";
     tag = finalAttrs.version;
-    hash = "sha256-cFfPSTCHhaZbf1Dy9nvWHd69P/pfZBjIKV1PcOSmQy4=";
+    hash = "sha256-qDcxv1wsdYh5QwrB9Qt8s+vN+XRDD6wynWjap3/sGjk=";
   };
 
   nativeBuildInputs = [ qt6Packages.wrapQtAppsHook ];
