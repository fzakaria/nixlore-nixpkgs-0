From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] gepetto-viewer-corba: clean
Date: Thu, 23 Oct 2025 14:17:37 +0000
Message-ID: <454919.patch.6fc2e5d5b123@nixpkgs.nixlore.dev>
In-Reply-To: <454919@nixpkgs.nixlore.dev>
References: <454919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454919/commits/6fc2e5d5b123cb9813d2481f33825f07ea82c92d
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gepetto-viewer-corba/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ge/gepetto-viewer-corba/package.nix b/pkgs/by-name/ge/gepetto-viewer-corba/package.nix
index c941bb97311e..b73f39144885 100644
--- a/pkgs/by-name/ge/gepetto-viewer-corba/package.nix
+++ b/pkgs/by-name/ge/gepetto-viewer-corba/package.nix
@@ -1,10 +1,8 @@
 {
-  boost,
   cmake,
   doxygen,
   fetchFromGitHub,
   fontconfig,
-  gepetto-viewer,
   lib,
   pkg-config,
   python3Packages,
