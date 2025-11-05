From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.tidypopgen: add missing dep
Date: Wed, 05 Nov 2025 21:53:52 +0000
Message-ID: <458957.patch.fff5f21e4dbf@nixpkgs.nixlore.dev>
In-Reply-To: <458957@nixpkgs.nixlore.dev>
References: <458957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458957/commits/fff5f21e4dbf0b9624d20aaf5cde1ba3728d7143
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 4df2ec6c11d9..dd4abf85e7f5 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1248,6 +1248,7 @@ let
       zlib.dev
     ];
     GrafGen = [ pkgs.zlib ];
+    tidypopgen = [pkgs.zlib.dev ];
     tikzDevice = with pkgs; [
       which
       texliveMedium
