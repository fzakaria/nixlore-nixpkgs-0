From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gobby: fix license, homepage
Date: Tue, 22 Sep 2026 15:09:34 +0000
Message-ID: <565886.patch.e5c533fba787@nixpkgs.nixlore.dev>
In-Reply-To: <565886@nixpkgs.nixlore.dev>
References: <565886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565886/commits/e5c533fba787f8e781fe3514031f5821ec05d3a0
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/go/gobby/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/gobby/package.nix b/pkgs/by-name/go/gobby/package.nix
index d97acf362679..b606d58655cc 100644
--- a/pkgs/by-name/go/gobby/package.nix
+++ b/pkgs/by-name/go/gobby/package.nix
@@ -54,10 +54,10 @@ stdenv.mkDerivation (finalAttrs: {
   preConfigure = "./autogen.sh";
 
   meta = {
-    homepage = "http://gobby.0x539.de/";
+    homepage = "https://github.com/gobby/gobby";
     description = "GTK-based collaborative editor supporting multiple documents in one session and a multi-user chat";
     mainProgram = "gobby-0.5";
-    license = lib.licenses.gpl2Plus;
+    license = lib.licenses.isc;
     maintainers = [ ];
     platforms = lib.platforms.all;
   };
