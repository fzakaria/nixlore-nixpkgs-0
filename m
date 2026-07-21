From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.libimath: fix build
Date: Tue, 21 Jul 2026 22:47:11 +0000
Message-ID: <544360.patch.3e37c49fa1ac@nixpkgs.nixlore.dev>
In-Reply-To: <544360@nixpkgs.nixlore.dev>
References: <544360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544360/commits/3e37c49fa1ac673d9b64c4a58b5cbf797d490590
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index a7c093f2200c..a67e8a34c6e0 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -718,6 +718,7 @@ let
       cmake
       pkg-config
     ];
+    libimath = [ pkgs.cmake ];
     libipldr = with pkgs; [
       cargo
       rustc
