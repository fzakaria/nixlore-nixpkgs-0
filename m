From: "D3vil0p3r" <crazysnob@live.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hayabusa-sec: add d3vil0p3r as a maintainer
Date: Thu, 06 Aug 2026 14:11:02 +0000
Message-ID: <549889.patch.29664ad739af@nixpkgs.nixlore.dev>
In-Reply-To: <549889@nixpkgs.nixlore.dev>
References: <549889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549889/commits/29664ad739afdb50fd699e6e5b5662dbb45b5e64
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hayabusa-sec/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/hayabusa-sec/package.nix b/pkgs/by-name/ha/hayabusa-sec/package.nix
index 0933d5c7d7b2..91a867cd6b87 100644
--- a/pkgs/by-name/ha/hayabusa-sec/package.nix
+++ b/pkgs/by-name/ha/hayabusa-sec/package.nix
@@ -40,7 +40,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # Skipping individual checks causes failure as `--skip` flags
   # end up passed to executing `hayabusa`
   # > error: unexpected argument '--skip' found
-
   doCheck = false;
 
   postInstall = ''
@@ -59,6 +58,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [
       jk
+      d3vil0p3r
     ];
     mainProgram = "hayabusa";
   };
