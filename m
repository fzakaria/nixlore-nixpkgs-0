From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mutmut: 3.8.1 -> 3.10.0
Date: Sat, 05 Dec 2026 21:17:20 +0000
Message-ID: <598107.patch.dbc14d26b6ba@nixpkgs.nixlore.dev>
In-Reply-To: <598107@nixpkgs.nixlore.dev>
References: <598107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598107/commits/dbc14d26b6ba2af8891e2253e1c9ceec2785074c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mutmut/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/mutmut/package.nix b/pkgs/by-name/mu/mutmut/package.nix
index c83488caf9bc..5d6c9c393289 100644
--- a/pkgs/by-name/mu/mutmut/package.nix
+++ b/pkgs/by-name/mu/mutmut/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "mutmut";
-  version = "3.8.1";
+  version = "3.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     repo = "mutmut";
     owner = "boxed";
     tag = finalAttrs.version;
-    hash = "sha256-M5OJ+b/+Ra8WEHLBgKMiINbTkRSuyjVGZqex2/alxcw=";
+    hash = "sha256-D+0lsjtao9Sq/LbXykfvOxs0ppscyJczPaIYlcMRQBI=";
   };
 
   postPatch = ''
