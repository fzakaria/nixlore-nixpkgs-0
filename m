From: "AhmedAmrNabil" <ahmedamr24680@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zrythm: add mainProgram to meta attributes
Date: Thu, 20 Aug 2026 12:32:29 +0000
Message-ID: <554684.patch.eb454563e9b3@nixpkgs.nixlore.dev>
In-Reply-To: <554684@nixpkgs.nixlore.dev>
References: <554684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554684/commits/eb454563e9b310f22203e101f6f852210ca210c9
X-GitHub-Login: AhmedAmrNabil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zr/zrythm/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/zr/zrythm/package.nix b/pkgs/by-name/zr/zrythm/package.nix
index 3d0a58f5a122..eac3af69fb29 100644
--- a/pkgs/by-name/zr/zrythm/package.nix
+++ b/pkgs/by-name/zr/zrythm/package.nix
@@ -217,5 +217,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.unix;
     broken = stdenv.hostPlatform.isDarwin;
     license = lib.licenses.agpl3Plus;
+    mainProgram = "zrythm";
   };
 })
