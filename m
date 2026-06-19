From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matplotlib: remove unused inputs
Date: Fri, 19 Jun 2026 18:27:48 +0000
Message-ID: <533379.patch.5d359cdd4d96@nixpkgs.nixlore.dev>
In-Reply-To: <533379@nixpkgs.nixlore.dev>
References: <533379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533379/commits/5d359cdd4d964fe5388449b13d246e4844dd7529
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: c4a9aae5c700 ("python3Packages.matplotlib: 3.10.9 -> 3.11.0")
---
 pkgs/development/python-modules/matplotlib/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
index c7fb77d7912e..9fea9767f130 100644
--- a/pkgs/development/python-modules/matplotlib/default.nix
+++ b/pkgs/development/python-modules/matplotlib/default.nix
@@ -13,8 +13,6 @@
   setuptools-scm,
   pytestCheckHook,
   python,
-  matplotlib,
-  fetchurl,
 
   # native libraries
   ffmpeg-headless,
