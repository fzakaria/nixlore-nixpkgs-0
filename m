From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.XYomics: add missing dep
Date: Mon, 16 Feb 2026 23:28:38 +0000
Message-ID: <491206.patch.3631a12e5e57@nixpkgs.nixlore.dev>
In-Reply-To: <491206@nixpkgs.nixlore.dev>
References: <491206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491206/commits/3631a12e5e572b2b07bf29f09fb3dec94ef496c3
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 750d71b4bce8..def9c10c335e 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1545,6 +1545,7 @@ let
         expat
         libxdmcp
       ];
+    XYomics = [ pkgs.boost ];
     HilbertVisGUI = [ pkgs.gtkmm2.dev ];
     textshaping = with pkgs; [
       harfbuzz.dev
