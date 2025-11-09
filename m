From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.python-openzwave: doesn't depend on systemd
Date: Sun, 09 Nov 2025 20:55:40 +0000
Message-ID: <460153.patch.40796a06a3f7@nixpkgs.nixlore.dev>
In-Reply-To: <460153@nixpkgs.nixlore.dev>
References: <460153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460153/commits/40796a06a3f7fcb1ce8d7209cbe3dde16a74bf84
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-openzwave/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-openzwave/default.nix b/pkgs/development/python-modules/python-openzwave/default.nix
index 6b516823c5ab..90025773dad4 100644
--- a/pkgs/development/python-modules/python-openzwave/default.nix
+++ b/pkgs/development/python-modules/python-openzwave/default.nix
@@ -4,7 +4,6 @@
   fetchPypi,
   isPy3k,
   pkg-config,
-  systemd,
   libyaml,
   openzwave,
   cython,
@@ -30,7 +29,6 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
-    systemd
     libyaml
     openzwave
     cython
