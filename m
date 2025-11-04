From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cargo-expand: add defelo to maintainers
Date: Tue, 04 Nov 2025 16:14:45 +0000
Message-ID: <458516.patch.1cb07de49a06@nixpkgs.nixlore.dev>
In-Reply-To: <458516@nixpkgs.nixlore.dev>
References: <458516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458516/commits/1cb07de49a06615a1ecb33c18a3cb6726ffa6566
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-expand/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ca/cargo-expand/package.nix b/pkgs/by-name/ca/cargo-expand/package.nix
index 5eb7042ae5ec..5aca7c581568 100644
--- a/pkgs/by-name/ca/cargo-expand/package.nix
+++ b/pkgs/by-name/ca/cargo-expand/package.nix
@@ -35,6 +35,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ];
     maintainers = with lib.maintainers; [
       xrelkd
+      defelo
     ];
     mainProgram = "cargo-expand";
   };
