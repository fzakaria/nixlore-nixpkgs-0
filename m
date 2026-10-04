From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libsForQt5.qtpim: fix invalid unstable version scheme
Date: Sun, 04 Oct 2026 14:20:49 +0000
Message-ID: <570155.patch.38e221fbb7d9@nixpkgs.nixlore.dev>
In-Reply-To: <570155@nixpkgs.nixlore.dev>
References: <570155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570155/commits/38e221fbb7d9ad57f813f9bc3dbe7c4c2b7cb8eb
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/541820
---
 pkgs/development/libraries/qt-5/5.15/srcs.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-5/5.15/srcs.nix b/pkgs/development/libraries/qt-5/5.15/srcs.nix
index ec5fdc9d5646..02d15fa2276e 100644
--- a/pkgs/development/libraries/qt-5/5.15/srcs.nix
+++ b/pkgs/development/libraries/qt-5/5.15/srcs.nix
@@ -22,7 +22,7 @@ lib.mapAttrs mk (lib.importJSON ./srcs-generated.json)
 // {
   # qtpim has no official releases
   qtpim = {
-    version = "unstable-2020-11-02";
+    version = "5.0.0-beta1-unstable-2020-10-01";
     src = fetchFromGitHub {
       owner = "qt";
       repo = "qtpim";
