From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] cegui: fix homepage
Date: Sun, 20 Sep 2026 03:08:53 +0000
Message-ID: <565116.patch.5e8158e89386@nixpkgs.nixlore.dev>
In-Reply-To: <565116@nixpkgs.nixlore.dev>
References: <565116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565116/commits/5e8158e89386a5f6194c1c03160e6bd0c319ebc5
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cegui/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ce/cegui/package.nix b/pkgs/by-name/ce/cegui/package.nix
index 1db62d4840cb..86549ac36cb4 100644
--- a/pkgs/by-name/ce/cegui/package.nix
+++ b/pkgs/by-name/ce/cegui/package.nix
@@ -62,7 +62,7 @@ stdenv.mkDerivation {
   meta = {
     # last successful hydra build on darwin was in 2025
     broken = stdenv.hostPlatform.isDarwin;
-    homepage = "http://cegui.org.uk/";
+    homepage = "https://github.com/paroj/cegui";
     description = "C++ Library for creating GUIs";
     mainProgram = "CEGUISampleFramework-0.9999";
     license = lib.licenses.mit;
