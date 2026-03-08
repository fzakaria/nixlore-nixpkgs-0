From: "Nadja Yang" <git@njy.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] lean4: add nadja-y as maintainer
Date: Sun, 08 Mar 2026 16:32:34 +0000
Message-ID: <497946.patch.bf507d8371ce@nixpkgs.nixlore.dev>
In-Reply-To: <497946@nixpkgs.nixlore.dev>
References: <497946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497946/commits/bf507d8371ce16c7ba6d1a401ad8985866adb7e5
X-GitHub-Login: nadja-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lean4/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/le/lean4/package.nix b/pkgs/by-name/le/lean4/package.nix
index fbe9891ea4ed..7f7c8962b0ba 100644
--- a/pkgs/by-name/le/lean4/package.nix
+++ b/pkgs/by-name/le/lean4/package.nix
@@ -98,6 +98,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       danielbritten
       jthulhu
+      nadja-y
     ];
     mainProgram = "lean";
   };
