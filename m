From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] why3: remove spurious dependencies
Date: Mon, 07 Dec 2026 05:35:36 +0000
Message-ID: <598615.patch.0312cd0b489a@nixpkgs.nixlore.dev>
In-Reply-To: <598615@nixpkgs.nixlore.dev>
References: <598615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598615/commits/0312cd0b489a89d8492dde7d6af0f6cafc1bd47a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ba8cfcbe308ab3fdcf702e32c5d8bea5ec9b3502)
---
 pkgs/applications/science/logic/why3/default.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/applications/science/logic/why3/default.nix b/pkgs/applications/science/logic/why3/default.nix
index 8e5b54b3cd1e..09b5027832b6 100644
--- a/pkgs/applications/science/logic/why3/default.nix
+++ b/pkgs/applications/science/logic/why3/default.nix
@@ -5,9 +5,6 @@
   stdenv,
   ocamlPackages,
   coqPackages,
-  rubber,
-  hevea,
-  emacs,
   version ? "1.8.2",
   ideSupport ? true,
   wrapGAppsHook3,
@@ -50,11 +47,6 @@ stdenv.mkDerivation rec {
     [
       ocamlgraph
       zarith
-      # Emacs compilation of why3.el
-      emacs
-      # Documentation
-      rubber
-      hevea
     ]
     ++
       lib.optional ideSupport
