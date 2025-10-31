From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/82] rPackages.SLmetrics: add missing dep
Date: Fri, 31 Oct 2025 23:06:41 +0000
Message-ID: <457385.patch.dc8b12e36fd8@nixpkgs.nixlore.dev>
In-Reply-To: <457385@nixpkgs.nixlore.dev>
References: <457385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457385/commits/dc8b12e36fd8f2e10581ec3acd9eac5aaa522df8
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 26b4c3f1f66d..776a38937991 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1282,6 +1282,7 @@ let
       zlib.dev
     ];
     GrafGen = [ pkgs.zlib ];
+    SLmetrics = [ pkgs.zlib.dev ];
     tidypopgen = [ pkgs.zlib.dev ];
     tikzDevice = with pkgs; [
       which
