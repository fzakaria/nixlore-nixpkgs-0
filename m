From: "Sirius902" <10891979+Sirius902@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bottles: add libxfixes to xorgDeps
Date: Sun, 27 Sep 2026 20:30:36 +0000
Message-ID: <567631.patch.0158ecfa910b@nixpkgs.nixlore.dev>
In-Reply-To: <567631@nixpkgs.nixlore.dev>
References: <567631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567631/commits/0158ecfa910b3dbcc997a34582ffb212b4fb06f3
X-GitHub-Login: Sirius902
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes mouse warp in Proton-based runners.
---
 pkgs/by-name/bo/bottles/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bo/bottles/package.nix b/pkgs/by-name/bo/bottles/package.nix
index 18294079be11..3ee4cbfe7396 100644
--- a/pkgs/by-name/bo/bottles/package.nix
+++ b/pkgs/by-name/bo/bottles/package.nix
@@ -39,6 +39,7 @@ let
             libxcursor
             libxdmcp
             libxext
+            libxfixes
             libxi
             libxinerama
             libxmu
