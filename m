From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] xh: remove aaronjheng from maintainers
Date: Sat, 20 Sep 2025 16:19:41 +0000
Message-ID: <444685.patch.767ee992d479@nixpkgs.nixlore.dev>
In-Reply-To: <444685@nixpkgs.nixlore.dev>
References: <444685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444685/commits/767ee992d4796dc288168ad86c77efc812fb623a
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cc52a08c42fa450a6b38458a772ff68607d04e08)
---
 pkgs/by-name/xh/xh/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/xh/xh/package.nix b/pkgs/by-name/xh/xh/package.nix
index 46ee94ee30b9..3155b5fc14d9 100644
--- a/pkgs/by-name/xh/xh/package.nix
+++ b/pkgs/by-name/xh/xh/package.nix
@@ -72,7 +72,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       figsoda
-      aaronjheng
       defelo
     ];
     mainProgram = "xh";
