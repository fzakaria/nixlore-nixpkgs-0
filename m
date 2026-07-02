From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] iina: add kinnrai to maintainers
Date: Thu, 02 Jul 2026 12:43:01 +0000
Message-ID: <537789.patch.5cdf83bda067@nixpkgs.nixlore.dev>
In-Reply-To: <537789@nixpkgs.nixlore.dev>
References: <537789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537789/commits/5cdf83bda067a2664afda9baa8601fe3d5086928
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ii/iina/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ii/iina/package.nix b/pkgs/by-name/ii/iina/package.nix
index 51a280835fbc..6b81eb4628a0 100644
--- a/pkgs/by-name/ii/iina/package.nix
+++ b/pkgs/by-name/ii/iina/package.nix
@@ -35,6 +35,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       arkivm
       FlameFlag
+      kinnrai
       stepbrobd
     ];
     mainProgram = "iina";
