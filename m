From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fceux: 2.8.0 -> 2.8.1
Date: Fri, 11 Dec 2026 03:00:37 +0000
Message-ID: <600603.patch.80c49b4d4136@nixpkgs.nixlore.dev>
In-Reply-To: <600603@nixpkgs.nixlore.dev>
References: <600603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600603/commits/80c49b4d41365811aaceaf9f49066355e2a516aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211030037.L0VEzbLPo3s8jg-sQchvYYwt_f1FBmV1u2eCjmMsCTU@z>

---
 pkgs/by-name/fc/fceux/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fc/fceux/package.nix b/pkgs/by-name/fc/fceux/package.nix
index 0ff4bc27e06f..f5167449c034 100644
--- a/pkgs/by-name/fc/fceux/package.nix
+++ b/pkgs/by-name/fc/fceux/package.nix
@@ -31,13 +31,13 @@ assert lib.elem ___qtVersion [
 ];
 stdenv.mkDerivation (finalAttrs: {
   pname = "fceux";
-  version = "2.8.0";
+  version = "2.8.1";
 
   src = fetchFromGitHub {
     owner = "TASEmulators";
     repo = "fceux";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7zjxuR26QZKWQBuya1eglTw/e9WBsNiveGRPh0ogmes=";
+    hash = "sha256-J2LZIOAcpPM1scgLU363jJrMggfigXepyCzYm8th34k=";
   };
 
   nativeBuildInputs = [
