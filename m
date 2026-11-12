From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] waylock: remove adamcstephens as maintainer
Date: Thu, 12 Nov 2026 17:57:16 +0000
Message-ID: <587285.patch.1fba3562341e@nixpkgs.nixlore.dev>
In-Reply-To: <587285@nixpkgs.nixlore.dev>
References: <587285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587285/commits/1fba3562341e9fc37ae6ba644f2d00d6625f4037
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waylock/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/wa/waylock/package.nix b/pkgs/by-name/wa/waylock/package.nix
index 62f9fb7ccb39..1ab2d556718b 100644
--- a/pkgs/by-name/wa/waylock/package.nix
+++ b/pkgs/by-name/wa/waylock/package.nix
@@ -64,7 +64,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Small screenlocker for Wayland compositors";
     license = lib.licenses.isc;
     maintainers = with lib.maintainers; [
-      adamcstephens
       jordanisaacs
     ];
     mainProgram = "waylock";
