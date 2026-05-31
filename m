From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maliit-framework: drop unused pcre dependency
Date: Sun, 31 May 2026 17:16:44 +0000
Message-ID: <526427.patch.2743dd7d29cb@nixpkgs.nixlore.dev>
In-Reply-To: <526427@nixpkgs.nixlore.dev>
References: <526427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526427/commits/2743dd7d29cbeeb2117508015c931691b8be2309
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maliit-framework/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ma/maliit-framework/package.nix b/pkgs/by-name/ma/maliit-framework/package.nix
index 54e06bafac77..98fccb280877 100644
--- a/pkgs/by-name/ma/maliit-framework/package.nix
+++ b/pkgs/by-name/ma/maliit-framework/package.nix
@@ -12,7 +12,6 @@
   libselinux,
   libsepol,
   libthai,
-  pcre,
   util-linux,
   wayland,
   libxtst,
@@ -46,7 +45,6 @@ stdenv.mkDerivation {
     libselinux
     libsepol
     libthai
-    pcre
     util-linux
     wayland
     libxdmcp
