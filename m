From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jogl: remove not required xcbuild
Date: Tue, 24 Mar 2026 09:40:02 +0000
Message-ID: <502982.patch.d5bc0894fc27@nixpkgs.nixlore.dev>
In-Reply-To: <502982@nixpkgs.nixlore.dev>
References: <502982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502982/commits/d5bc0894fc273b38ab074459645f2743823e98c9
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/jogl/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/jo/jogl/package.nix b/pkgs/by-name/jo/jogl/package.nix
index 6c09360c2c47..d947085c0203 100644
--- a/pkgs/by-name/jo/jogl/package.nix
+++ b/pkgs/by-name/jo/jogl/package.nix
@@ -7,7 +7,6 @@
   git,
   xmlstarlet,
   stripJavaArchivesHook,
-  xcbuild,
   udev,
   libxxf86vm,
   libxt,
@@ -76,9 +75,6 @@ stdenv.mkDerivation {
     git
     xmlstarlet
     stripJavaArchivesHook
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    xcbuild
   ];
 
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
