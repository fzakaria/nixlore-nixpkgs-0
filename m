From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codex: remove delafthi from maintainers
Date: Wed, 09 Dec 2026 09:31:23 +0000
Message-ID: <599764.patch.77722e95e33f@nixpkgs.nixlore.dev>
In-Reply-To: <599764@nixpkgs.nixlore.dev>
References: <599764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599764/commits/77722e95e33f6c1137cdfab8f85df40b39016d2e
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codex/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
index 54d0ae97a9ee..0e5d7d2a9393 100644
--- a/pkgs/by-name/co/codex/package.nix
+++ b/pkgs/by-name/co/codex/package.nix
@@ -299,7 +299,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.asl20;
     mainProgram = "codex";
     maintainers = with lib.maintainers; [
-      delafthi
       jeafleohj
       malo
     ];
