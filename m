From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.saeMSPE: add missing dep
Date: Wed, 05 Nov 2025 21:59:26 +0000
Message-ID: <458959.patch.dc9dd3350daf@nixpkgs.nixlore.dev>
In-Reply-To: <458959@nixpkgs.nixlore.dev>
References: <458959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458959/commits/dc9dd3350daf616f6431444ad75f75d7916e0206
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 4df2ec6c11d9..b70ee2f6de7a 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1200,6 +1200,7 @@ let
       quantlib.dev
       boost.dev
     ];
+    saeMSPE = [ pkgs.gsl.dev ];
     sf = with pkgs; [
       pkg-config
       sqlite.dev
