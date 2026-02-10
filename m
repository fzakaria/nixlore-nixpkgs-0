From: "Zane van Iperen" <zane@zanevaniperen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] uasm: add myself as maintainer
Date: Tue, 10 Feb 2026 15:33:39 +0000
Message-ID: <489125.patch.bd41e8db9288@nixpkgs.nixlore.dev>
In-Reply-To: <489125@nixpkgs.nixlore.dev>
References: <489125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489125/commits/bd41e8db92882c29ba457498f9d9ada6670f67cf
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ua/uasm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ua/uasm/package.nix b/pkgs/by-name/ua/uasm/package.nix
index 0aaa745457ff..0968d2b4c4c8 100644
--- a/pkgs/by-name/ua/uasm/package.nix
+++ b/pkgs/by-name/ua/uasm/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation(finalAttrs: {
     description = "Free MASM-compatible assembler based on JWasm";
     mainProgram = "uasm";
     platforms = lib.platforms.unix;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.zane ];
     license = lib.licenses.watcom;
     broken = stdenv.hostPlatform.isDarwin;
   };
