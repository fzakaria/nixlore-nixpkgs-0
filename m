From: "detroyejr" <detroyejr@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.Rsubbotools: fix build
Date: Wed, 05 Nov 2025 02:48:51 +0000
Message-ID: <458702.patch.57eebe3af7cb@nixpkgs.nixlore.dev>
In-Reply-To: <458702@nixpkgs.nixlore.dev>
References: <458702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458702/commits/57eebe3af7cb30c79d1177ce9eed8182cbf23041
X-GitHub-Login: detroyejr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 4df2ec6c11d9..d57c7f0e162a 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -942,6 +942,7 @@ let
     oligo = [ pkgs.zlib.dev ];
     gmapR = [ pkgs.zlib.dev ];
     Rsubread = [ pkgs.zlib.dev ];
+    Rsubbotools = [ pkgs.gsl ];
     XVector = [ pkgs.zlib.dev ];
     Rsamtools = with pkgs; [
       zlib.dev
