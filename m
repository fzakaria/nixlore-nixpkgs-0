From: "lordkekz" <lordkekz@lkekz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] eli: Set meta.mainProgram
Date: Tue, 07 Apr 2026 19:30:27 +0000
Message-ID: <507698.patch.de7db44bc898@nixpkgs.nixlore.dev>
In-Reply-To: <507698@nixpkgs.nixlore.dev>
References: <507698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507698/commits/de7db44bc898945c1f78fe46934038a1ea6be7a3
X-GitHub-Login: lordkekz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/eli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/el/eli/package.nix b/pkgs/by-name/el/eli/package.nix
index 8cc97376d153..f467e31cc569 100644
--- a/pkgs/by-name/el/eli/package.nix
+++ b/pkgs/by-name/el/eli/package.nix
@@ -104,6 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://eli-project.sourceforge.net/";
     license = lib.licenses.gpl2;
+    mainProgram = "eli";
     maintainers = with lib.maintainers; [
       timokau
       lordkekz
