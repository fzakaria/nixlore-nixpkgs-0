From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/82] rPackages.saeMSPE: add missing dep
Date: Fri, 31 Oct 2025 23:06:35 +0000
Message-ID: <457385.patch.c43244115586@nixpkgs.nixlore.dev>
In-Reply-To: <457385@nixpkgs.nixlore.dev>
References: <457385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457385/commits/c432441155869353677cf92d5ddaf12a74901d81
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 27f2882c109f..26b4c3f1f66d 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1233,6 +1233,7 @@ let
       quantlib.dev
       boost.dev
     ];
+    saeMSPE = [ pkgs.gsl.dev ];
     sf = with pkgs; [
       pkg-config
       sqlite.dev
