From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.subliminal: add meta.mainProgram
Date: Wed, 06 Aug 2025 03:14:45 +0000
Message-ID: <431338.patch.15676a826be0@nixpkgs.nixlore.dev>
In-Reply-To: <431338@nixpkgs.nixlore.dev>
References: <431338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431338/commits/15676a826be0e836a008bb7982b1eda8d815d743
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/subliminal/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/subliminal/default.nix b/pkgs/development/python-modules/subliminal/default.nix
index 9c97b8a8861d..638f8a1315a8 100644
--- a/pkgs/development/python-modules/subliminal/default.nix
+++ b/pkgs/development/python-modules/subliminal/default.nix
@@ -83,6 +83,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python library to search and download subtitles";
+    mainProgram = "subliminal";
     homepage = "https://github.com/Diaoul/subliminal";
     changelog = "https://github.com/Diaoul/subliminal/blob/${version}/HISTORY.rst";
     license = lib.licenses.mit;
