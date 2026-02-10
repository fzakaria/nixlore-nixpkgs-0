From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] uasm: drop thiagokokada from maintainers
Date: Tue, 10 Feb 2026 12:13:13 +0000
Message-ID: <489059.patch.369678aa954f@nixpkgs.nixlore.dev>
In-Reply-To: <489059@nixpkgs.nixlore.dev>
References: <489059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489059/commits/369678aa954f961b90cb78fd1d892bd1c7fa626d
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ua/uasm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ua/uasm/package.nix b/pkgs/by-name/ua/uasm/package.nix
index 0cf93bfc5dd1..a4e3051775fc 100644
--- a/pkgs/by-name/ua/uasm/package.nix
+++ b/pkgs/by-name/ua/uasm/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
     description = "Free MASM-compatible assembler based on JWasm";
     mainProgram = "uasm";
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ thiagokokada ];
+    maintainers = [ ];
     license = lib.licenses.watcom;
     broken = stdenv.hostPlatform.isDarwin;
   };
