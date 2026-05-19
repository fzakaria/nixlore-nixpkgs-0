From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] flare: added maintainer
Date: Tue, 19 May 2026 02:44:16 +0000
Message-ID: <521791.patch.7842828d084f@nixpkgs.nixlore.dev>
In-Reply-To: <521791@nixpkgs.nixlore.dev>
References: <521791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521791/commits/7842828d084f63cb1272220df79bf3d71ead90be
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flare/engine.nix | 1 +
 pkgs/by-name/fl/flare/game.nix   | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/by-name/fl/flare/engine.nix b/pkgs/by-name/fl/flare/engine.nix
index 55ed135f8d7e..95ce693768c4 100644
--- a/pkgs/by-name/fl/flare/engine.nix
+++ b/pkgs/by-name/fl/flare/engine.nix
@@ -39,6 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       aanderse
       McSinyx
+      philocalyst
     ];
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/fl/flare/game.nix b/pkgs/by-name/fl/flare/game.nix
index 0ec86b74347b..d887d0d86717 100644
--- a/pkgs/by-name/fl/flare/game.nix
+++ b/pkgs/by-name/fl/flare/game.nix
@@ -27,6 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       aanderse
       McSinyx
+      philocalyst
     ];
     license = lib.licenses.cc-by-sa-30;
     platforms = lib.platforms.unix;
