From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] why3: remove spurious dependencies
Date: Fri, 27 Nov 2026 20:00:35 +0000
Message-ID: <594327.patch.ba8cfcbe308a@nixpkgs.nixlore.dev>
In-Reply-To: <594327@nixpkgs.nixlore.dev>
References: <594327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594327/commits/ba8cfcbe308ab3fdcf702e32c5d8bea5ec9b3502
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
