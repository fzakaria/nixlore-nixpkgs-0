From: "Hackcraft_" <hackcraft_@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dioxus-cli: add myself as a maintainer
Date: Fri, 11 Sep 2026 17:16:58 +0000
Message-ID: <562345.patch.b40f737b89a0@nixpkgs.nixlore.dev>
In-Reply-To: <562345@nixpkgs.nixlore.dev>
References: <562345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562345/commits/b40f737b89a0d9126dc57316e9297bf47dabfdac
X-GitHub-Login: realhackcraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dioxus-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/di/dioxus-cli/package.nix b/pkgs/by-name/di/dioxus-cli/package.nix
index ac1b16c123b1..bd630a7e0025 100644
--- a/pkgs/by-name/di/dioxus-cli/package.nix
+++ b/pkgs/by-name/di/dioxus-cli/package.nix
@@ -96,6 +96,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ];
     maintainers = with lib.maintainers; [
       anish
+      hackcraft_
     ];
     platforms = lib.platforms.all;
     mainProgram = "dx";
