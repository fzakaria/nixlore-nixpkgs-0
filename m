From: "Ameer Taweel" <ameertaweel2002@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jwasm: fix license
Date: Sat, 14 Nov 2026 10:58:49 +0000
Message-ID: <588078.patch.5c946564d0e9@nixpkgs.nixlore.dev>
In-Reply-To: <588078@nixpkgs.nixlore.dev>
References: <588078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588078/commits/5c946564d0e95d8dcad0c4ec0c34099bb7b3e44d
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jw/jwasm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/jw/jwasm/package.nix b/pkgs/by-name/jw/jwasm/package.nix
index 298260757503..64210b8cbcfa 100644
--- a/pkgs/by-name/jw/jwasm/package.nix
+++ b/pkgs/by-name/jw/jwasm/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "MASM-compatible x86 assembler";
     changelog = "https://github.com/Baron-von-Riedesel/JWasm/releases/tag/${finalAttrs.src.rev}";
     mainProgram = "jwasm";
-    license = lib.licenses.gpl2Plus;
+    license = lib.licenses.watcom;
     maintainers = [ ];
     platforms = lib.platforms.unix;
     broken = stdenv.hostPlatform.isDarwin;
