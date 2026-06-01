From: "Ian Mitchell" <mitchell.ian.2001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] supercollider: re-enable QtWebEngine
Date: Mon, 01 Jun 2026 16:09:44 +0000
Message-ID: <526765.patch.743e259f4ae1@nixpkgs.nixlore.dev>
In-Reply-To: <526765@nixpkgs.nixlore.dev>
References: <526765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526765/commits/743e259f4ae14524a675dc17a28b18e9f37bbacc
X-GitHub-Login: pretentiousUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/supercollider/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/supercollider/default.nix b/pkgs/development/interpreters/supercollider/default.nix
index 9af09c3b6386..7e770fb48683 100644
--- a/pkgs/development/interpreters/supercollider/default.nix
+++ b/pkgs/development/interpreters/supercollider/default.nix
@@ -83,7 +83,7 @@ stdenv.mkDerivation rec {
   cmakeFlags = [
     "-DSC_WII=OFF"
     "-DSC_EL=${if useSCEL then "ON" else "OFF"}"
-    (lib.cmakeBool "SC_USE_QTWEBENGINE" false)
+    (lib.cmakeBool "SC_USE_QTWEBENGINE" true)
   ];
 
   passthru = {
