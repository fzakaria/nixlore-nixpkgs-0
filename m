From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] novelwriter: 26.2.3 -> 26.3
Date: Sat, 05 Dec 2026 03:15:29 +0000
Message-ID: <597776.patch.63dc14cfcf11@nixpkgs.nixlore.dev>
In-Reply-To: <597776@nixpkgs.nixlore.dev>
References: <597776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597776/commits/63dc14cfcf119ab1224abfcffdacc65176feb8e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/novelwriter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/novelwriter/package.nix b/pkgs/by-name/no/novelwriter/package.nix
index 22077cb802c8..883b25b4516a 100644
--- a/pkgs/by-name/no/novelwriter/package.nix
+++ b/pkgs/by-name/no/novelwriter/package.nix
@@ -7,7 +7,7 @@
   nix-update-script,
 }:
 let
-  version = "26.2.3";
+  version = "26.3";
 in
 python3.pkgs.buildPythonApplication {
   pname = "novelwriter";
@@ -18,7 +18,7 @@ python3.pkgs.buildPythonApplication {
     owner = "saga-soft";
     repo = "novelWriter";
     tag = "v${version}";
-    hash = "sha256-cAhqOTlwdhZpBHDxguKzdgvDjLKVIxIGGb1BOymWW5g=";
+    hash = "sha256-v/ibi7Uo9Duu3fjafwmabXuhlwRelNdt8iAq70eWhho=";
   };
 
   nativeBuildInputs = [ qt6.wrapQtAppsHook ];
