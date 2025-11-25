From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pax-utils: 1.3.8 -> 1.3.10
Date: Tue, 25 Nov 2025 06:31:30 +0000
Message-ID: <464821.patch.6bb3244ff84c@nixpkgs.nixlore.dev>
In-Reply-To: <464821@nixpkgs.nixlore.dev>
References: <464821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464821/commits/6bb3244ff84c5785988434e6c3c426b018fcbbb1
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://gitweb.gentoo.org/proj/pax-utils.git/log/?h=v1.3.10
---
 pkgs/by-name/pa/pax-utils/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/pax-utils/package.nix b/pkgs/by-name/pa/pax-utils/package.nix
index e93d7989ee33..735039521fcc 100644
--- a/pkgs/by-name/pa/pax-utils/package.nix
+++ b/pkgs/by-name/pa/pax-utils/package.nix
@@ -18,12 +18,12 @@
 
 stdenv.mkDerivation rec {
   pname = "pax-utils";
-  version = "1.3.8";
+  version = "1.3.10";
 
   src = fetchgit {
     url = "https://anongit.gentoo.org/git/proj/pax-utils.git";
     rev = "v${version}";
-    hash = "sha256-fOdiZcS1ZWGN8U5v65LzGIZJD6hCl5dbLMHDpSyms+8=";
+    hash = "sha256-qoFXQ/RqvdjsVhXVZZjWKnE0khak9HjOGi/UrfTLS8M=";
   };
 
   strictDeps = true;
