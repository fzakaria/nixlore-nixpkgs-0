From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] novelwriter: 26.2.2 -> 26.2.3
Date: Wed, 25 Nov 2026 06:38:10 +0000
Message-ID: <592858.patch.6ec8df99b0ee@nixpkgs.nixlore.dev>
In-Reply-To: <592858@nixpkgs.nixlore.dev>
References: <592858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592858/commits/6ec8df99b0ee643b0d66542e8eceadc2226e0044
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/novelwriter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/novelwriter/package.nix b/pkgs/by-name/no/novelwriter/package.nix
index bc034c1fa8d6..22077cb802c8 100644
--- a/pkgs/by-name/no/novelwriter/package.nix
+++ b/pkgs/by-name/no/novelwriter/package.nix
@@ -7,7 +7,7 @@
   nix-update-script,
 }:
 let
-  version = "26.2.2";
+  version = "26.2.3";
 in
 python3.pkgs.buildPythonApplication {
   pname = "novelwriter";
@@ -18,7 +18,7 @@ python3.pkgs.buildPythonApplication {
     owner = "saga-soft";
     repo = "novelWriter";
     tag = "v${version}";
-    hash = "sha256-WkV1Un3ktrVDANpwmW7PCwOHmVb5aePb7k4QkKAKRRg=";
+    hash = "sha256-cAhqOTlwdhZpBHDxguKzdgvDjLKVIxIGGb1BOymWW5g=";
   };
 
   nativeBuildInputs = [ qt6.wrapQtAppsHook ];
