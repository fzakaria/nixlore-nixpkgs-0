From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/82] rPackages.tidypopgen: add missing dep
Date: Fri, 31 Oct 2025 23:06:34 +0000
Message-ID: <457385.patch.30be4f81d6c9@nixpkgs.nixlore.dev>
In-Reply-To: <457385@nixpkgs.nixlore.dev>
References: <457385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457385/commits/30be4f81d6c957ac936dc5972907eb8d2e706911
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index b8a67f7a3cf3..27f2882c109f 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1281,6 +1281,7 @@ let
       zlib.dev
     ];
     GrafGen = [ pkgs.zlib ];
+    tidypopgen = [ pkgs.zlib.dev ];
     tikzDevice = with pkgs; [
       which
       texliveMedium
