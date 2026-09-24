From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] cargo-pgrx: add anish as maintainer
Date: Thu, 24 Sep 2026 09:44:23 +0000
Message-ID: <566457.patch.330bf6acf77c@nixpkgs.nixlore.dev>
In-Reply-To: <566457@nixpkgs.nixlore.dev>
References: <566457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566457/commits/330bf6acf77c13ebfb34e3bf5e97ffd6f6ae73b9
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/development/tools/rust/cargo-pgrx/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/rust/cargo-pgrx/default.nix b/pkgs/development/tools/rust/cargo-pgrx/default.nix
index c87a92c1e75f..7c9ddaecbe31 100644
--- a/pkgs/development/tools/rust/cargo-pgrx/default.nix
+++ b/pkgs/development/tools/rust/cargo-pgrx/default.nix
@@ -58,6 +58,7 @@ let
         maintainers = with lib.maintainers; [
           happysalada
           matthiasbeyer
+          anish
         ];
         mainProgram = "cargo-pgrx";
       };
