From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] python3Packages.bokeh: don't test coverage
Date: Thu, 23 Oct 2025 03:16:58 +0000
Message-ID: <454759.patch.18d2433f218e@nixpkgs.nixlore.dev>
In-Reply-To: <454759@nixpkgs.nixlore.dev>
References: <454759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454759/commits/18d2433f218e6208046994752541aa717e36c821
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bokeh/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/bokeh/default.nix b/pkgs/development/python-modules/bokeh/default.nix
index 62f0badbdc7b..73474c854bb0 100644
--- a/pkgs/development/python-modules/bokeh/default.nix
+++ b/pkgs/development/python-modules/bokeh/default.nix
@@ -21,7 +21,6 @@
   channels,
   click,
   colorcet,
-  coverage,
   firefox,
   geckodriver,
   isort,
@@ -81,7 +80,6 @@ buildPythonPackage rec {
     channels
     click
     colorcet
-    coverage
     firefox
     geckodriver
     isort
