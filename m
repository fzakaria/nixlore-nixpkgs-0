From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/18] ooklaserver: clean up after `x86_64-darwin` drop
Date: Sun, 12 Jul 2026 20:02:26 +0000
Message-ID: <541168.patch.059979d3d975@nixpkgs.nixlore.dev>
In-Reply-To: <541168@nixpkgs.nixlore.dev>
References: <541168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541168/commits/059979d3d975db1ff61a3365546b099754eefeb0
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oo/ooklaserver/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/oo/ooklaserver/package.nix b/pkgs/by-name/oo/ooklaserver/package.nix
index 34c3fc8e0949..53604b67e2f1 100644
--- a/pkgs/by-name/oo/ooklaserver/package.nix
+++ b/pkgs/by-name/oo/ooklaserver/package.nix
@@ -8,7 +8,6 @@ let
   filenameMapping = {
     "x86_64-linux" = "OoklaServer-linux-x86_64-static-musl.zip";
     "aarch64-linux" = "OoklaServer-linux-aarch64-static-musl.zip";
-    # Mach-O universal binary with 2 architectures: [x86_64:Mach-O 64-bit executable x86_64] [arm64]
     "aarch64-darwin" = "OoklaServer-macosx.zip";
     "x86_64-windows" = "OoklaServer-windows64.zip";
     "i686-windows" = "OoklaServer-windows32.zip";
